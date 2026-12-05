param([ValidateSet("Debug","Release")] [string]$Config="Release", [switch]$Run)
$ErrorActionPreference = "Stop"
& (Join-Path $PSScriptRoot 'configure-vs.ps1') -Build -Config $Config
if ($Run) {
    $exe = Join-Path $PSScriptRoot "x64\$Config\LakeFishing3D.exe"
    Start-Process -FilePath $exe -WorkingDirectory (Split-Path -Parent $exe)
}
