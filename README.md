# Pump Startup Alarm Verification

A software-based control-engineering project that verifies whether PLC logic can correctly distinguish a healthy pump start from a failed start.

The pump response was simulated in OpenModelica. The resulting flow signals were replayed in CODESYS, where a Structured Text function block evaluated pump-start success and alarm timing.

![Healthy and failed pump-start signals](evidence/startup-flow.png)

## Control requirement

When a run command is active:

- Confirm startup when flow exceeds `0.001 m³/s` (`1 L/s`).
- Raise a start-failure alarm if sufficient flow is not established within `6 s`.
- Keep the result latched until the run command is cleared.
- Reset the timer when the command is cancelled.

The threshold and timeout are provisional engineering settings used for verification.

## Test results

| Test | Condition | Result |
|---|---|---|
| Healthy start | Simulated flow exceeded `1 L/s` after `4.235 s`. | Flow was confirmed and no alarm occurred. |
| Failed start | Simulated shaft speed remained near zero and flow remained zero. | Start-failure alarm occurred after `6.017 s`. |
| Cancel and restart | Command was active for `4 s`, cancelled for `1 s`, then reapplied with zero flow. | The timer reset correctly and the alarm occurred `6.007 s` after restart. |

The CODESYS task interval was `20 ms`. Both alarm results met the acceptance window:

```text
6.000 s ≤ alarm delay ≤ 6.020 s
