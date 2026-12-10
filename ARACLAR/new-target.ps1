param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

$ErrorActionPreference = 'Stop'

function Closed([string]$reason) {
    [pscustomobject]@{ status = 'closed'; reason = $reason } | ConvertTo-Json -Compress
    exit 1
}

try {
    $systemRoot = Split-Path $PSScriptRoot -Parent
    $templateRoot = Join-Path $systemRoot 'SABLONLAR'
    if (-not (Test-Path $templateRoot)) { Closed "template directory not found: $templateRoot" }

    $target = [System.IO.Path]::GetFullPath($Path)
    if (Test-Path $target) {
        if (-not (Test-Path $target -PathType Container)) { Closed "path exists and is not a directory: $target" }
        $existing = @(Get-ChildItem $target -Force)
        if ($existing.Count -gt 0) { Closed "target directory is not empty: $target" }
    }
    else {
        New-Item -ItemType Directory -Force $target | Out-Null
    }

    $copied = @()
    foreach ($file in @('CAMPAIGN.md','LEAD.md','KAPSAM.md','MODEL.md','LEDGER.tsv')) {
        $src = Join-Path $templateRoot $file
        if (-not (Test-Path $src)) { Closed "missing template: $file" }
        Copy-Item $src (Join-Path $target $file) -Force
        $copied += $file
    }

    New-Item -ItemType Directory -Force (Join-Path $target 'RUN') | Out-Null
    New-Item -ItemType Directory -Force (Join-Path $target 'target') | Out-Null

    [pscustomobject]@{ status = 'open'; target = $target; files = $copied; dirs = @('RUN','target') } | ConvertTo-Json -Compress
    exit 0
}
catch {
    Closed "new-target: $($_.Exception.Message)"
}
