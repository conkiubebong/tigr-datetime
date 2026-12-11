# tigr-datetime tests.
#   powershell -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
param([string]$Daomai = "daomai")
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $here
$out = Join-Path ([IO.Path]::GetTempPath()) "tigr-datetime-tests"
New-Item -ItemType Directory -Force $out | Out-Null
$exe = Join-Path $out "test_datetime.exe"
& $Daomai build (Join-Path $here "test_datetime.tg") -o $exe --path $root --strict
if ($LASTEXITCODE -ne 0) { Write-Host "RESULT: FAIL (build)"; exit 1 }
& $exe
if ($LASTEXITCODE -ne 0) { Write-Host "RESULT: FAIL (run)"; exit 1 }
Write-Host "RESULT: PASS"
