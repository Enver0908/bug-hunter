param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('scope','mainnet','approval')]
    [string]$Check,

    [Parameter(Mandatory = $true)]
    [string]$TargetRoot,

    [string]$Path,
    [string]$Command,
    [string]$Report
)

$ErrorActionPreference = 'Stop'

function Open-Result([string[]]$evidence = @()) {
    [pscustomobject]@{ check = $Check; status = 'open'; reasons = @(); evidence = @($evidence) }
}
function Closed-Result([string]$reason) {
    [pscustomobject]@{ check = $Check; status = 'closed'; reasons = @($reason); evidence = @() }
}

try {
    $root = (Resolve-Path $TargetRoot).Path
    $kapsamPath = Join-Path $root 'KAPSAM.md'
    $leadPath = Join-Path $root 'LEAD.md'

    switch ($Check) {
        'scope' {
            if ([string]::IsNullOrWhiteSpace($Path)) { $r = Closed-Result 'scope: -Path is required.'; break }
            if (-not (Test-Path $kapsamPath)) { $r = Closed-Result 'scope: KAPSAM.md not found.'; break }

            $rel = $Path
            if ([System.IO.Path]::IsPathRooted($Path)) {
                try {
                    $full = [System.IO.Path]::GetFullPath($Path)
                    if ($full.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
                        $rel = $full.Substring($root.Length).TrimStart('\','/')
                    }
                } catch { }
            }
            $rel = $rel -replace '^target[\\/]hydration-node[\\/]', ''
            $rel = $rel.Replace('\','/')

            if ($rel -match '^(KANIT|HUNT\.md|DENEYLER\.md|MODEL\.md|KAPSAM\.md)') {
                $r = Open-Result @('system artifact'); break
            }

            $kapsam = Get-Content $kapsamPath -Raw -Encoding UTF8
            $hit = $false
            $ids = @()
            foreach ($line in ($kapsam -split "`r?`n")) {
                if ($line -notmatch '^\|') { continue }
                if ($line -match '^\|[\s\-:|]+\|$') { continue }
                $cells = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim().Trim('`').Trim('*') })
                $ioIdx = -1
                for ($i = 0; $i -lt $cells.Count; $i++) {
                    if ($cells[$i] -match '^(In|Out)$') { $ioIdx = $i; break }
                }
                if ($ioIdx -lt 0 -or $cells[$ioIdx] -ne 'In') { continue }
                for ($i = 0; $i -lt $cells.Count; $i++) {
                    if ($i -eq $ioIdx) { continue }
                    $c = $cells[$i].Replace('\','/')
                    if ([string]::IsNullOrWhiteSpace($c)) { continue }
                    if ($c -like "*$rel*" -or $rel -like "*$c*") {
                        $hit = $true
                        if ($cells.Count -gt 1) { $ids += $cells[1] }
                        break
                    }
                }
            }
            if ($hit) { $r = Open-Result $ids } else { $r = Closed-Result "scope: path is not In in KAPSAM: $Path" }
        }

        'mainnet' {
            if ([string]::IsNullOrWhiteSpace($Command)) { $r = Open-Result @('no command'); break }
            $bad = 'signAndSend|submitExtrinsic|eth_sendRawTransaction|sendTransaction|--broadcast|PRIVATE_KEY|private_key|mnemonic|mainnet'
            if ($Command -match $bad) { $r = Closed-Result "mainnet: pattern found: $Command" }
            else { $r = Open-Result @('no mainnet pattern') }
        }

        'approval' {
            $approval = $false
            $candidates = @($leadPath)
            if ($Report) { $candidates += (Join-Path $root $Report) }
            foreach ($f in $candidates) {
                if (-not (Test-Path $f)) { continue }
                $text = Get-Content $f -Raw -Encoding UTF8
                if ($text -match '(?im)approved_by\**\s*"?\s*[:|]\s*"?\s*\S+' -and $text -match '(?im)approved_at\**\s*"?\s*[:|]\s*"?\s*\S+') {
                    $approval = $true
                }
            }
            if ($approval) { $r = Open-Result @('approval record') } else { $r = Closed-Result 'approval: no human approval record.' }
        }
    }
}
catch {
    $r = [pscustomobject]@{ check = $Check; status = 'closed'; reasons = @("hunt-check error: $($_.Exception.Message)"); evidence = @() }
}

if (-not $r) { $r = [pscustomobject]@{ check = $Check; status = 'closed'; reasons = @('unknown error'); evidence = @() } }
$r | ConvertTo-Json -Depth 3 -Compress
if ($r.status -eq 'open') { exit 0 } else { exit 1 }
