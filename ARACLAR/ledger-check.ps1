param(
    [Parameter(Mandatory = $true)]
    [string]$TargetRoot
)

$ErrorActionPreference = 'Stop'

function Closed([string]$reason) {
    [pscustomobject]@{ check = 'ledger'; status = 'closed'; reasons = @($reason) }
}

try {
    $root = (Resolve-Path $TargetRoot).Path
    $ledgerPath = Join-Path $root 'LEDGER.tsv'
    if (-not (Test-Path $ledgerPath)) {
        $r = Closed 'ledger: LEDGER.tsv not found.'
    }
    else {
        $lines = @(Get-Content $ledgerPath -Encoding UTF8)
        if ($lines.Count -lt 1) {
            $r = Closed 'ledger: empty file.'
        }
        else {
            $required = @('id','campaign','status','lead','guard','sequence','value','evidence','next','note','updated')
            $header = @($lines[0] -split "`t" | ForEach-Object { $_.Trim() })
            $errors = New-Object System.Collections.Generic.List[string]

            if ($header.Count -ne $required.Count) {
                $errors.Add("header: expected $($required.Count) columns, got $($header.Count).")
            }
            else {
                for ($i = 0; $i -lt $required.Count; $i++) {
                    if ($header[$i] -ne $required[$i]) {
                        $errors.Add("header: column $($i+1) expected '$($required[$i])', got '$($header[$i])'.")
                    }
                }
            }

            $statuses = @('OPEN','ACTIVE','KILLED','PARKED','KNOWN','PRIVILEGED','FINDING','COVERAGE')
            $ids = @{}
            $active = 0
            $leadPath = Join-Path $root 'LEAD.md'
            $leadText = if (Test-Path $leadPath) { Get-Content $leadPath -Raw -Encoding UTF8 } else { '' }

            for ($lineNo = 2; $lineNo -le $lines.Count; $lineNo++) {
                $line = $lines[$lineNo - 1]
                if ([string]::IsNullOrWhiteSpace($line)) { continue }
                $cells = @($line -split "`t" | ForEach-Object { $_.Trim() })
                if ($cells.Count -ne $required.Count) {
                    $errors.Add("line ${lineNo}: expected $($required.Count) columns, got $($cells.Count).")
                    continue
                }

                $row = @{}
                for ($i = 0; $i -lt $required.Count; $i++) { $row[$required[$i]] = $cells[$i] }
                $nextValue = if ($row.next -eq '-') { '' } else { $row.next }
                $noteValue = if ($row.note -eq '-') { '' } else { $row.note }

                if ([string]::IsNullOrWhiteSpace($row.id)) { $errors.Add("line ${lineNo}: id is empty."); continue }
                if ($ids.ContainsKey($row.id)) { $errors.Add("line ${lineNo}: duplicate id '$($row.id)'.") }
                $ids[$row.id] = $true

                if ($statuses -notcontains $row.status) {
                    $errors.Add("line ${lineNo}: invalid status '$($row.status)'.")
                }
                if ([string]::IsNullOrWhiteSpace($row.campaign)) { $errors.Add("line ${lineNo}: campaign is empty.") }
                if ([string]::IsNullOrWhiteSpace($row.lead)) { $errors.Add("line ${lineNo}: lead is empty.") }

                if (($row.status -eq 'OPEN' -or $row.status -eq 'ACTIVE') -and ([string]::IsNullOrWhiteSpace($row.guard) -or [string]::IsNullOrWhiteSpace($row.sequence))) {
                    $errors.Add("line ${lineNo}: $($row.status) requires guard and sequence; otherwise use COVERAGE.")
                }
                if ($row.status -eq 'OPEN' -and [string]::IsNullOrWhiteSpace($nextValue)) {
                    $errors.Add("line ${lineNo}: OPEN requires next.")
                }
                if ($row.status -eq 'ACTIVE') {
                    $active++
                    if (-not (Test-Path $leadPath)) {
                        $errors.Add("line ${lineNo}: ACTIVE requires LEAD.md.")
                    }
                    else {
                        if ($leadText -notmatch "(?m)^\s*\*\*Lead ID:\*\*\s*$([regex]::Escape($row.id))\s*$") {
                            $errors.Add("line ${lineNo}: LEAD.md Lead ID does not match '$($row.id)'.")
                        }
                        if ($leadText -notmatch '(?m)^\s*\*\*Status:\*\*\s*ACTIVE\s*$') {
                            $errors.Add("line ${lineNo}: LEAD.md Status is not ACTIVE.")
                        }
                        if ($leadText -notmatch '(?m)^\s*\*\*Scope ID \+ path:\*\*\s*\S+') {
                            $errors.Add("line ${lineNo}: LEAD.md has no scope ID.")
                        }
                    }
                    if ([string]::IsNullOrWhiteSpace($nextValue)) {
                        $errors.Add("line ${lineNo}: ACTIVE requires next.")
                    }
                }
                if ($row.status -eq 'KILLED' -and [string]::IsNullOrWhiteSpace($noteValue)) {
                    $errors.Add("line ${lineNo}: KILLED requires note (kill note).")
                }
                if ($row.status -eq 'PARKED' -and [string]::IsNullOrWhiteSpace($noteValue)) {
                    $errors.Add("line ${lineNo}: PARKED requires note (trigger).")
                }
                if ($row.status -eq 'FINDING') {
                    $run = Join-Path (Join-Path $root 'RUN') $row.id
                    if (-not (Test-Path $run)) {
                        $errors.Add("line ${lineNo}: FINDING requires RUN/$($row.id)/.")
                    }
                    else {
                        if (-not (Get-ChildItem $run -Filter 'poc*' -File -ErrorAction SilentlyContinue)) {
                            $errors.Add("line ${lineNo}: FINDING requires RUN/$($row.id)/poc*.")
                        }
                        if (-not (Test-Path (Join-Path $run 'run.log'))) {
                            $errors.Add("line ${lineNo}: FINDING requires RUN/$($row.id)/run.log.")
                        }
                    }
                }
                if (($row.status -eq 'KNOWN' -or $row.status -eq 'PRIVILEGED' -or $row.status -eq 'COVERAGE') -and -not [string]::IsNullOrWhiteSpace($nextValue)) {
                    $errors.Add("line ${lineNo}: $($row.status) must not have next.")
                }
            }

            if ($active -gt 1) { $errors.Add("ledger: more than one ACTIVE lead ($active).") }

            if ($errors.Count -gt 0) {
                $r = [pscustomobject]@{ check = 'ledger'; status = 'closed'; reasons = @($errors) }
            }
            else {
                $r = [pscustomobject]@{ check = 'ledger'; status = 'open'; reasons = @(); evidence = @("$($ids.Count) leads; $active active") }
            }
        }
    }
}
catch {
    $r = Closed "ledger: $($_.Exception.Message)"
}

if (-not $r) { $r = Closed 'ledger: unknown error.' }
$r | ConvertTo-Json -Depth 4 -Compress
if ($r.status -eq 'open') { exit 0 } else { exit 1 }
