$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$report = Join-Path $root 'reports'
New-Item -ItemType Directory -Path $report -Force | Out-Null
foreach ($name in @('git','node','npm','npx','arduino-cli','g++','code')) {
  $state = if (Get-Command $name -ErrorAction SilentlyContinue) { 'FOUND' } else { 'MISSING' }
  Write-Host "$name : $state"
}
if (-not (Get-Command g++ -ErrorAction SilentlyContinue)) {
  Write-Host 'NOT TESTED: g++ not found; host tests skipped.' -ForegroundColor Yellow
  exit 0
}
& g++ -std=c++17 -Wall -Wextra -pedantic (Join-Path $root 'tests\controller.test.cpp') -o (Join-Path $report 'controller-test.exe')
if ($LASTEXITCODE -ne 0) { Write-Host 'FAIL: test compilation' -ForegroundColor Red; exit 1 }
& (Join-Path $report 'controller-test.exe')
if ($LASTEXITCODE -ne 0) { Write-Host 'FAIL: host logic assertions' -ForegroundColor Red; exit 1 }
Write-Host 'PASS: host controller tests' -ForegroundColor Green
exit 0
