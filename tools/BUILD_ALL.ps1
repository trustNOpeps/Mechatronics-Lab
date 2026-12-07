$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
if (-not (Get-Command arduino-cli -ErrorAction SilentlyContinue)) {
  Write-Host 'BLOCKED: arduino-cli not available. Install from official Arduino docs.' -ForegroundColor Yellow
  exit 2
}
$targets = @(
  (Join-Path $root 'arduino\ultrasonic_servo'),
  (Join-Path $root 'examples\traffic_light'),
  (Join-Path $root 'examples\button_led')
)
$report = Join-Path $root 'reports'
New-Item -ItemType Directory -Path $report -Force | Out-Null
$failed = 0
foreach ($target in $targets) {
  $name = Split-Path $target -Leaf
  Write-Host "Compiling $name ..."
  $output = & arduino-cli compile --fqbn arduino:avr:uno --output-dir (Join-Path $report "build-$name") $target 2>&1
  $status = $LASTEXITCODE
  $output | Out-String | Set-Content (Join-Path $report "build-$name.log")
  if ($status -eq 0) { Write-Host "PASS $name" -ForegroundColor Green }
  else { Write-Host "FAIL $name (see reports)" -ForegroundColor Red; $failed++ }
}
if ($failed -gt 0) { exit 1 }
exit 0
