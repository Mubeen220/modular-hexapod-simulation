# Simulation notes

`HexapodFULLWORKING.slx` contains 18 From Workspace inputs named `LEG1_coxa` through `LEG6_tibia`. Each takes a two-column array containing time in seconds and angle in radians. The assembly uses the STEP files in this directory.

`run_demo.m` exposes the original alternating tripod profile and the neutral pose. Swing amplitudes are positive magnitudes. The profile applies negative coxa and femur motion and positive tibia motion in the imported joint coordinates.

The neutral coxa, femur, and tibia angles are 0, 2.6, and 4.2 rad. Leg 2 uses a coxa reference of pi rad and leg 5 uses a femur reference of 5.74 rad. These values compensate for the imported model's joint orientations. Verify the coordinate mapping and travel limits before transferring trajectories to hardware.

`Gait.m` is the original tripod script. `positionlegs.m` defines the original neutral pose. `motionleg3.m` and `leg3position.m` capture single-leg experiments. `walkinggait.m` is an experimental variant that sweeps the coxa through both swing and stance.

`testing.slx` and `testing1.slx` are early single-leg models (leg 3 only), kept as development snapshots. Use `HexapodFULLWORKING.slx` for the full robot.

The coxa jumps in `leg3position.m` (0.36 rad) and `walkinggait.m` (0.20 rad) were removed. The new curves were checked numerically in Python, not run in MATLAB.
