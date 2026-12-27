# ROS 1 export

`Hexapod_URDF/` contains the original SolidWorks export packaged for ROS 1. Its URDF describes 19 links and 18 revolute joints, and uses package-relative paths to the mesh files. The package includes RViz display and Gazebo spawn launch files.

## Joint limits

The SolidWorks export set every limit to zero, which locks the joints. They now use **estimates** from typical SG90 figures: 180° of travel, 0.176 N·m (1.8 kgf·cm), and 10.47 rad/s (0.1 s per 60°). Measure the real servos and mounting angles before controlling hardware.

| Joint | Lower (rad) | Upper (rad) | Positive rotation |
| --- | ---: | ---: | --- |
| Coxa | -1.5708 | 1.5708 | Clockwise from above |
| Femur | -1.5708 | 1.5708 | Lowers the leg |
| Tibia | -2.6180 | 0.5236 | Raises the foot |

Zero is the flat CAD pose. Femur -0.6 and tibia -2.1 give a standing pose, which `display.launch` uses as its starting point. These angles differ from the Simscape model, whose imported joints have other zero positions.

All coxa axes point the same way. Equal coxa sweeps on all six legs therefore turn this model rather than move it forward. Forward walking needs a separate sweep for each leg.

## Checks

`pytest tests` loads the URDF in MuJoCo and checks the joint ranges, referenced files, and standing pose. The launch files have not been run in ROS since these changes.

## Launch files

`display.launch` opens RViz with joint sliders. The Gazebo launch file spawns the model and does not provide a gait controller.
