# Generate a native Visual Studio 2022 solution beside the source files.
param([switch]$Build, [ValidateSet("Debug","Release")] [string]$Config="Debug")
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$cmakeExe = $null
$cmake = Get-Command cmake -ErrorAction SilentlyContinue
if ($cmake) { $cmakeExe = $cmake.Source }
else {
    $vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    if (Test-Path -LiteralPath $vswhere) {
        $installation = & $vswhere -latest -version '[17.0,18.0)' -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
        if ($installation) { $cmakeExe = Join-Path $installation 'Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe' }
    }
    if (-not $cmakeExe -or -not (Test-Path -LiteralPath $cmakeExe)) {
        $clion = Get-ChildItem "$env:ProgramFiles\JetBrains" -Directory -Filter 'CLion*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
        if ($clion) { $cmakeExe = Join-Path $clion.FullName 'bin\cmake\win\x64\bin\cmake.exe' }
    }
}
if (-not $cmakeExe -or -not (Test-Path -LiteralPath $cmakeExe)) { throw "CMake 3.24+ is required. Install Visual Studio Desktop development with C++." }
# A moved copy needs a fresh cache; ordinary rebuilds retain feature checks.
$freshArgs = @()
$cache = Join-Path $root 'CMakeCache.txt'
if (Test-Path -LiteralPath $cache) {
    $cacheLines = Get-Content -LiteralPath $cache
    $expectedRoot = $root.Replace('\','/')
    if ($cacheLines -notcontains "CMAKE_HOME_DIRECTORY:INTERNAL=$expectedRoot" -or
        $cacheLines -notcontains "CMAKE_CACHEFILE_DIR:INTERNAL=$expectedRoot" -or
        $cacheLines -notcontains "CMAKE_GENERATOR:INTERNAL=Visual Studio 17 2022") {
        $freshArgs = @('--fresh')
    }
}
& $cmakeExe @freshArgs -S $root -B $root -G 'Visual Studio 17 2022' -A x64 '-DCMAKE_CONFIGURATION_TYPES=Debug;Release'
if ($LASTEXITCODE -ne 0) { throw "Generation failed. Install Visual Studio 2022 with Desktop development with C++ and Windows SDK." }
if ($Build) {
    & $cmakeExe --build $root --config $Config --target LakeFishing3D --parallel
    if ($LASTEXITCODE -ne 0) { throw "Build failed: $Config" }
}
Write-Host "Open: $root\FishLack3D.sln"
Write-Host "Game: $root\x64\$Config\LakeFishing3D.exe"

