# Pump Startup Alarm Verification

A software-based control-engineering project that verifies whether PLC logic can correctly distinguish a healthy pump start from a failed start during an open-loop pump command.

The pump response was simulated in OpenModelica. The resulting flow signals were replayed in CODESYS, where a Structured Text function block evaluated pump-start success and alarm timing.

![Healthy and failed pump-start signals](evidence/startup-flow.png)

## Control requirement

When a run command is active:

- Confirm startup when flow exceeds `0.001 m³/s` (`1 L/s`).
- Raise a start-failure alarm if sufficient flow is not established within `6 s`.
- Keep the detected outcome latched until the run command is cleared.

The 1 L/s flow-confirmation threshold and 6 s startup timeout are verification setpoints selected to exercise the PLC logic against the supplied simulation traces. 
They were not derived from a specific pump curve, manufacturer operating envelope, process safety requirement, flow-instrument specification or commissioning data. 
Deployment setpoints must be established for the actual pump, drive, piping system, process conditions and flow instrument.


## Test results

| Test | Condition | Result |
|---|---|---|
| Healthy start | Simulated flow exceeded `1 L/s` after `4.235 s`. | Flow was confirmed and no alarm occurred. |
| Failed start | Simulated shaft speed remained near zero and flow remained zero. | Start-failure alarm occurred after `6.017 s`. |

The CODESYS task interval was `20 ms`. The observed failed-start alarm delay met the timing acceptance window:
```text
6.000 s ≤ alarm delay ≤ 6.020 s
