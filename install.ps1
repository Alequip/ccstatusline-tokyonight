# Restaura las configuraciones de este repo en su ubicacion correcta.
$ErrorActionPreference = "Stop"
$repo = $PSScriptRoot

# --- ccstatusline ---
$dest = Join-Path $env:USERPROFILE ".config\ccstatusline"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $repo "ccstatusline\settings.json") (Join-Path $dest "settings.json") -Force
Write-Host "OK  ccstatusline -> $dest\settings.json"

Write-Host "`nListo. El status line se actualiza en el proximo render."
