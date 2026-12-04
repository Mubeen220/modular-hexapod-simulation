# ROS 1 export

`Hexapod_URDF/` contains the original SolidWorks export packaged for ROS 1. Its URDF describes 19 links and 18 revolute joints, and uses package-relative paths to the mesh files. The package includes RViz display and Gazebo spawn launch files.

The joint position limits, effort limits, and velocity limits are all zero in the original export. Establish the correct hardware travel, effort, velocity, and joint directions before adding motion control. The Gazebo launch file spawns the model and does not provide a gait controller.
