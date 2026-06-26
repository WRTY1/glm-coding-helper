param(
    [switch]$Recreate,
    [switch]$SkipInstall,
    [switch]$NoSmokeTest,
    [string[]]$PipArg = @()
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    throw "uv is required. Install uv first: https://docs.astral.sh/uv/"
}

$argsList = @("scripts\setup_backend.py", "--target", "gpu")
if ($Recreate) { $argsList += "--recreate" }
if ($SkipInstall) { $argsList += "--skip-install" }
if ($NoSmokeTest) { $argsList += "--no-smoke-test" }
foreach ($arg in $PipArg) {
    $argsList += "--pip-arg=$arg"
}

python @argsList
