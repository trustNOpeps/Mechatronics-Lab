---
name: arduino-uas
description: Use for authorized Arduino Uno, Tinkercad Circuits and VS Code mechatronics practice in this repository; compile sketches, check wiring and test simulation results. Do not use for prohibited examination assistance.
---

# Arduino UAS Practice

1. Read `AGENTS.md`, `README.md`, and `docs/tinkercad-workflow.md`.
2. Run the environment validation task. Check `arduino-cli`, `arduino:avr`, `Servo`, Node.js 20+, Chrome and Tinkercad MCP availability. Do not claim setup is complete before observing outputs.
3. For a coding task, specify the component inventory, pin mapping, expected inputs and outputs, boundary conditions, and power limitations.
4. Use a standalone Arduino sketch for Tinkercad editor. Run `arduino-cli compile --fqbn arduino:avr:uno <sketch-path>` for board compilation.
5. Use the configured third-party Tinkercad MCP only after `tinkercad_status` confirms authentication. Verify parts via `tinkercad_list_parts`.
6. Always open or create a new *practice* circuit before `tinkercad_build_circuit`, which replaces the active design. Do not modify or overwrite existing exam/account designs without explicit permission.
7. Verify the created circuit using `tinkercad_get_circuit` and test via `tinkercad_simulate`, `tinkercad_set_part` with the live published tool schemas. Log observed results, not expected results disguised as real observations.
8. For the existing ultrasonic + servo case, test 10cm→90°, 20cm→90°, 21cm→0°, 30cm→0°, and timeout→0°. Document that these are example threshold values rather than calibrated physical behavior.
9. If MCP is unavailable, do not bypass authentication or modify browser internals. Use Arduino CLI to verify code and provide a manual Tinkercad workflow or authorized Wokwi alternative.
10. Report PASS / FAIL / WARNING / NOT TESTED, with evidence. Never auto-submit an examination or assume assistance is allowed during the actual UAS.
