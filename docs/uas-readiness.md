# Arduino UAS practice: VS Code + Codex + Tinkercad MCP

Existing working reference: [ultrasonic_servo.ino](../arduino/ultrasonic_servo/ultrasonic_servo.ino), controller logic and host test.

## Windows prerequisites
- VS Code, Node.js 20+, Google Chrome
- Arduino CLI (official: https://docs.arduino.cc/arduino-cli/installation)
- Optional g++ for host tests (e.g. MSYS2)
- Existing Tinkercad account; do not share credentials

## Enable MCP for Codex, only if not already configured
In `$HOME\.codex\config.toml` (back up this file before changes):

```toml
[mcp_servers.tinkercad-circuits]
command = "npx"
args = ["-y", "tinkercad-circuits-mcp"]
```

Run `npx -y tinkercad-circuits-mcp login` and sign in interactively using Chrome. Restart Codex and call `tinkercad_status`. Verify `signedIn: true`. This integration changes the editor internals, not an Autodesk public API.

## Setup, no auto-upload
```powershell
arduino-cli core update-index
arduino-cli core install arduino:avr
arduino-cli lib install Servo
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\VERIFY.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\BUILD_ALL.ps1
```

## Controlled simulation workflow
1. Call `tinkercad_status` and `tinkercad_list_parts`.
2. Create a *new* practice circuit with `tinkercad_open_circuit`; never replace unrelated circuit.
3. Build a self-contained sketch (no extra header files unless supported).
4. Use `tinkercad_get_circuit` to audit the persisted design.
5. Use `tinkercad_set_part` then `tinkercad_simulate` to check ultrasonic at 10, 20, 21, and 30 cm and missing echo.
6. Compare actual values to expected servo angles: 90, 90, 0, 0, 0 degrees.
7. Capture logs/screenshot; record FAIL if actual observation differs.

## Caution
- Tinkercad MCP and its editor integration may break without notice.
- Wokwi VS Code / CI has separate license/token requirements.
- A successful host logic test does not prove Arduino board compilation or circuit simulation.
- Exam automation only if explicitly authorized by the instructor; no auto-submit.
