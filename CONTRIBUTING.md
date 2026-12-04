# Contributing

Run the default demo before editing the model. For gait changes, describe the starting pose, period, amplitudes, and which legs move in each phase. Include a short recording or a joint-angle plot when it helps show the result.

## Starting points

- Add foot–ground contact and measure chassis displacement over several cycles.
- Establish the physical joint limits and coordinate conventions before adding them to the URDF. Keep those values traceable to the hardware and assembly.
- Implement a wave gait and compare its timing and stance legs with the baseline tripod gait.
- Document and verify servo mounting or component substitutions against the original assembly.

Keep generated MATLAB caches and local credentials out of commits. When a change needs new CAD geometry, include the required source or exported geometry and explain which model references it.
