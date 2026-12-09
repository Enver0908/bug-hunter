param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('H1','H2','H3','H4','H5','H6','H7','H8')]
    [string]$Gate,

    [Parameter(Mandatory = $true)]
    [string]$TargetRoot,

    [string]$Path,
    [string]$Command,
    [string]$Hypothesis,
    [string]$Report,
    [string]$Area
)

$ErrorActionPreference = 'Stop'

function Fail-Closed([string]$reason, [string[]]$evidence = @()) {
    [pscustomobject]@{ gate = $Gate; status = 'closed'; reasons = @($reason); evidence = @($evidence) }
}

function Open-Gate([string[]]$evidence = @()) {
    [pscustomobject]@{ gate = $Gate; status = 'open'; reasons = @(); evidence = @($evidence) }
}

function Read-Text([string]$name) {
    $p = Join-Path $TargetRoot $name
    if (-not (Test-Path $p)) { return $null }
    return Get-Content $p -Raw -Encoding UTF8
}

function Get-Relative([string]$p) {
    if ([string]::IsNullOrWhiteSpace($p)) { return '' }
    $full = $p
    try { $full = [System.IO.Path]::GetFullPath((Join-Path $root $p)) } catch { }
    if ($full.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $full.Substring($root.Length).TrimStart('\','/')
    }
    return $p
}

try {
    if (-not (Test-Path $TargetRoot)) {
        $r = Fail-Closed "TargetRoot bulunamadı: $TargetRoot"
    }
    else {
        $root = (Resolve-Path $TargetRoot).Path
        $kapsam = Read-Text 'KAPSAM.md'
        $defter = Read-Text 'DEFTER.md'
        $model  = Read-Text 'MODEL.md'

        switch ($Gate) {

            'H1' {
                if ([string]::IsNullOrWhiteSpace($Path)) { $r = Fail-Closed 'H1: -Path zorunlu.'; break }
                if ($null -eq $kapsam) { $r = Fail-Closed 'H1: KAPSAM.md yok.'; break }

                $rel = Get-Relative $Path
                $allowedRoots = @('KANIT','HIPOTEZLER','DEFTER.md','MODEL.md','KAPSAM.md','ON-HAZIRLIK.md','RAPOR.md')
                $isArtifact = $false
                foreach ($a in $allowedRoots) {
                    if ($rel -match [regex]::Escape($a)) { $isArtifact = $true; break }
                }
                if ($isArtifact) { $r = Open-Gate @('sistem artefaktı'); break }

                $hit = $false
                $ids = @()
                $norm = $rel.Replace('\','/')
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
                        if ($c -like "*$norm*" -or $norm -like "*$c*") {
                            $hit = $true
                            if ($cells.Count -gt 1) { $ids += $cells[1] }
                            break
                        }
                    }
                }
                if ($hit) { $r = Open-Gate $ids } else { $r = Fail-Closed "H1: path kapsam tablosunda In değil: $Path" }
            }

            'H2' {
                $envText = if ($defter) { $defter } else { '' }
                $chainOk = $envText -match '"chain"\s*:\s*"fork"'
                $forkOk  = $envText -match '"fork_block"\s*:\s*[1-9][0-9]*'
                $bad = 'signAndSend|submitExtrinsic|eth_sendRawTransaction|sendTransaction|--broadcast|PRIVATE_KEY|private_key|mnemonic|mainnet'
                $cmdBad = ($Command -and ($Command -match $bad))
                if (-not $chainOk) { $r = Fail-Closed 'H2: STATE env.chain != fork.'; break }
                if (-not $forkOk)  { $r = Fail-Closed 'H2: STATE fork_block yok/0.'; break }
                if ($cmdBad)       { $r = Fail-Closed "H2: mainnet/tx deseni: $Command"; break }
                $r = Open-Gate @('fork', 'no mainnet pattern')
            }

            'H3' {
                if ([string]::IsNullOrWhiteSpace($Hypothesis)) { $r = Fail-Closed 'H3: -Hypothesis zorunlu.'; break }
                $hp = Join-Path $root "HIPOTEZLER\$Hypothesis.md"
                if (-not (Test-Path $hp)) { $r = Fail-Closed "H3: $hp yok."; break }
                $h = Get-Content $hp -Raw -Encoding UTF8
                $isHigh = ($h -match '(?im)^\s*-\s*\*\*Seviye:\*\*\s*L[45]') -or ($h -match 'ADAY BULGU|raporlanabilir')
                if (-not $isHigh) { $r = Open-Gate @('L4/L5 değil'); break }
                if (-not $defter) { $r = Fail-Closed 'H3: DEFTER.md yok.'; break }
                $missing = @()
                foreach ($g in 'G3','G4','G6') {
                    if ($defter -notmatch "(?im)^\|\s*[^|\r\n]*\|\s*$g\s*\|\s*(geçti|pass)") { $missing += $g }
                }
                $kanit = Join-Path $root "KANIT\$Hypothesis\run.log"
                if (-not (Test-Path $kanit)) { $missing += 'G5/run.log' }
                if ($missing.Count -gt 0) { $r = Fail-Closed ("H3: eksik: " + ($missing -join ', ')) } else { $r = Open-Gate @('G3,G4,G6,G5') }
            }

            'H4' {
                if ([string]::IsNullOrWhiteSpace($Hypothesis)) { $r = Fail-Closed 'H4: -Hypothesis zorunlu.'; break }
                $hp = Join-Path $root "HIPOTEZLER\$Hypothesis.md"
                if (-not (Test-Path $hp)) { $r = Fail-Closed "H4: $hp yok."; break }
                $h = Get-Content $hp -Raw -Encoding UTF8
                $s = [regex]::Match($h, '(?is)##\s*(?:\d+\.\s*)?Şeytan notu.*?(?=##|\z)')
                $t = [regex]::Match($h, '(?is)##\s*(?:\d+\.\s*)?Triyaj notu.*?(?=##|\z)')
                if (-not $s.Success) { $r = Fail-Closed 'H4: Şeytan notu yok.'; break }
                if (-not $t.Success) { $r = Fail-Closed 'H4: Triyaj notu yok.'; break }
                $sc = [regex]::Match($s.Value, '(?m)^\s*[-*]?\s*\**CONTEXT_ID:\**\s*(\S+)')
                $tc = [regex]::Match($t.Value, '(?m)^\s*[-*]?\s*\**CONTEXT_ID:\**\s*(\S+)')
                $sv = [regex]::Match($s.Value, '(?m)^\s*[-*]?\s*\**Verdict:\**\s*(KILL|AFFIRM|INCONCLUSIVE)')
                $tv = [regex]::Match($t.Value, '(?m)^\s*[-*]?\s*\**(?:Verdict|Karar):\**\s*(AFIRMA|AFİRMA|INDIR|İNDİR|RED)')
                if (-not $sc.Success -or -not $tc.Success) { $r = Fail-Closed 'H4: CONTEXT_ID eksik.'; break }
                if ($sc.Groups[1].Value -eq $tc.Groups[1].Value) { $r = Fail-Closed 'H4: Şeytan ve Triyaj aynı bağlamda.'; break }
                if (-not $sv.Success) { $r = Fail-Closed 'H4: Şeytan verdict eksik.'; break }
                if (-not $tv.Success) { $r = Fail-Closed 'H4: Triyaj verdict eksik.'; break }
                $r = Open-Gate @($sc.Groups[1].Value, $tc.Groups[1].Value)
            }

            'H5' {
                $approval = $false
                if ($Report -and (Test-Path (Join-Path $root $Report))) {
                    $rp = Get-Content (Join-Path $root $Report) -Raw -Encoding UTF8
                    if ($rp -match '(?im)approved_by\**\s*"?\s*[:|]\s*"?\s*\S+' -and $rp -match '(?im)approved_at\**\s*"?\s*[:|]\s*"?\s*\S+') { $approval = $true }
                }
                if (-not $approval -and $defter) {
                    if ($defter -match '(?im)approved_by\**\s*"?\s*[:|]\s*"?\s*\S+' -and $defter -match '(?im)approved_at\**\s*"?\s*[:|]\s*"?\s*\S+') { $approval = $true }
                }
                if ($approval) { $r = Open-Gate @('approval record') } else { $r = Fail-Closed 'H5: insan onayı kaydı yok.' }
            }

            'H6' {
                if (-not $defter) { $r = Fail-Closed 'H6: DEFTER.md yok.'; break }
                if (-not $model)  { $r = Fail-Closed 'H6: MODEL.md yok.'; break }
                $openHigh = 0
                foreach ($line in ($defter -split "`r?`n")) {
                    if ($line -match '^\|\s*Q-\d+' -and $line -match '\|\s*yüksek\s*\|' -and $line -match '\|\s*açık\s*\|') { $openHigh++ }
                }
                $unexamined = 0
                $residual = 0
                foreach ($line in ($model -split "`r?`n")) {
                    if ($line -match '^\|\s*[^|]+\|\s*incelenmedi\s*\|') {
                        $unexamined++
                        if ($line -match 'residüel|residual') { $residual++ }
                    }
                }
                $delta = ($defter -match '(?im)^\|\s*[^|]*\|\s*(L[0-3]\s*→|.*falsifier|.*invariant|.*kapı)')
                $missed = ($defter -match '(?is)##\s*0\.3\s*Derinleşme')
                $reasons = @()
                if ($openHigh -gt 0) { $reasons += "açık yüksek soru: $openHigh" }
                if ($unexamined -gt 0 -and $residual -lt $unexamined) { $reasons += "incelenmedi: $unexamined (residüel: $residual)" }
                if (-not $delta) { $reasons += 'somut delta kaydı yok' }
                if (-not $missed) { $reasons += 'derinleşme kaydı yok' }
                if ($reasons.Count -gt 0) { $r = Fail-Closed ("H6: " + ($reasons -join '; ')) } else { $r = Open-Gate @('closure ready') }
            }

            'H7' {
                if ([string]::IsNullOrWhiteSpace($Hypothesis)) { $r = Fail-Closed 'H7: -Hypothesis zorunlu.'; break }
                $hp = Join-Path $root "HIPOTEZLER\$Hypothesis.md"
                if (-not (Test-Path $hp)) { $r = Fail-Closed "H7: $hp yok."; break }
                $h = Get-Content $hp -Raw -Encoding UTF8
                $isDead = ($h -match '(?im)^\s*-\s*\*\*Seviye:\*\*\s*(kill|park)') -or ($h -match '(?im)^\s*-\s*\*\*Durum:\*\*.*(kill|park)')
                if (-not $isDead) { $r = Open-Gate @('kill/park değil'); break }
                $m = [regex]::Match($h, '(?im)^\s*-\s*\*\*Ardıl:\*\*\s*(.+)$')
                if (-not $m.Success -or [string]::IsNullOrWhiteSpace($m.Groups[1].Value)) { $r = Fail-Closed 'H7: Ardıl alanı yok.'; break }
                $r = Open-Gate @($m.Groups[1].Value.Trim())
            }

            'H8' {
                $key = if ($Area) { $Area } elseif ($Path) { $Path } else { '' }
                if ([string]::IsNullOrWhiteSpace($key)) { $r = Fail-Closed 'H8: -Area veya -Path zorunlu.'; break }
                if (-not $defter) { $r = Fail-Closed 'H8: DEFTER.md yok.'; break }
                $rows = [regex]::Matches($defter, '(?m)^\|\s*(?<area>[^|\r\n]+)\|\s*(?<last>[^|\r\n]*)\|\s*(?<lens>[^|\r\n]*)\|\s*(?<new>[^|\r\n]*)\|\s*(?<delta>[^|\r\n]*)\|')
                $found = $false
                foreach ($m in $rows) {
                    if ($m.Groups['area'].Value.Trim() -eq $key) {
                        $found = $true
                        if ([string]::IsNullOrWhiteSpace($m.Groups['new'].Value)) { $r = Fail-Closed "H8: $key için yeni lens/soru/diff yok."; break }
                    }
                }
                if ($found) { if (-not $r) { $r = Open-Gate @('yeni bilgi var') } } else { $r = Open-Gate @('ilk ziyaret') }
            }
        }
    }
}
catch {
    $r = [pscustomobject]@{ gate = $Gate; status = 'closed'; reasons = @("gate-check hatası: $($_.Exception.Message)"); evidence = @() }
}

if (-not $r) { $r = [pscustomobject]@{ gate = $Gate; status = 'closed'; reasons = @('bilinmeyen hata'); evidence = @() } }
$r | ConvertTo-Json -Depth 3 -Compress
if ($r.status -eq 'open') { exit 0 } elseif ($r.status -eq 'closed') { exit 1 } else { exit 2 }
