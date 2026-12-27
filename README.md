<h1 align="center">Six Legs, 18 Joints</h1>
<h3 align="center">A lightweight hexapod robot, from CAD to tripod gait</h3>

<p align="center">
  <img alt="SolidWorks" src="https://img.shields.io/badge/CAD-SolidWorks-c1121f">
  <img alt="MATLAB Simscape" src="https://img.shields.io/badge/Simulation-MATLAB%20Simscape-e16737">
  <img alt="ROS 1 URDF" src="https://img.shields.io/badge/Export-ROS%201%20URDF-22314e">
  <img alt="PLA" src="https://img.shields.io/badge/Structure-339%20g%20PLA-2a9d8f">
</p>

A master's research project on a lightweight six-legged robot with **18 revolute joints**. Lattice features in the legs and cutouts in the chassis remove material to reduce mass. The project includes the SolidWorks design, static analysis of PLA components, a MATLAB/Simscape Multibody model, and a ROS URDF export.

<p align="center"><a href="https://cdn.jsdelivr.net/gh/Mubeen220/modular-hexapod-simulation@main/media/alternating-tripod.mp4"><img src="media/tripod-preview.gif" width="720" alt="Simscape animation showing the two alternating tripods"></a></p>

*The two tripods alternate every second in a two-second cycle. The chassis stays in place in this simulation.*

[Run the simulation](#run-the-simulation) · [Watch the tripod gait](https://cdn.jsdelivr.net/gh/Mubeen220/modular-hexapod-simulation@main/media/alternating-tripod.mp4) · [Watch the single-leg test](https://cdn.jsdelivr.net/gh/Mubeen220/modular-hexapod-simulation@main/media/single-leg.mp4) · [View the poster](docs/project-poster.pdf)

## From CAD to gait simulation

| Mechanical design | Static structural analysis | Gait simulation |
| :---: | :---: | :---: |
| ![SolidWorks render of the hexapod](media/hexapod-cad.png) | ![SolidWorks SimulationXpress von Mises stress plot for the body plate](media/chassis-stress.jpg) | ![Simscape model with the six leg subsystems](media/simscape-model.png) |
| The SolidWorks assembly combines a perforated chassis with six lattice-legged modules. | SimulationXpress estimates stress and deflection in the four PLA parts under separate static loads. | Simscape coordinates 18 revolute joints with prescribed position trajectories. |

## Run the simulation

Use **MATLAB R2025b** with **Simulink**, **Simscape**, and **Simscape Multibody**. Open the repository root as the MATLAB current folder, then run:

```matlab
addpath('simulation')
out = run_demo;
```

Open the Mechanics Explorer or Multibody Explorer for the model to view the motion. If the viewer does not open automatically, use the model's Simscape Multibody visualization controls. The launcher loads the CAD-based assembly and supplies the joint trajectories. The STEP files needed by the assembly sit beside the model.

### Try a slower gait

Change just the period from **2 to 3 seconds**. Compare the time between tripod swaps in the baseline and the slower run. The interval increases from **1 to 1.5 seconds**.

```matlab
out = run_demo(Period=3);
```

Use `run_demo(Mode="neutral", Duration=5)` to hold the standing pose for five seconds. Periods and durations are in seconds. Amplitudes are in radians, in **coxa, femur, tibia** order. The original MATLAB scripts remain alongside the launcher for comparison.

## What the demos show

Each leg uses a coxa, femur, and tibia. The full demo alternates legs **1, 3, 5** with **2, 4, 6** on a two-second cycle. The chassis stays in place during this demonstration of joint coordination. The single-leg recording shows articulation from the side.

### Tripod groups from above

The positions below follow the URDF chassis frame, with **+X up** and **+Y to the right**.

| | | |
| :---: | :---: | :---: |
| | 🟠 **2** | |
| 🔵 **1** | | 🔵 **3** |
| | **Chassis** | |
| 🟠 **6** | | 🟠 **4** |
| | 🔵 **5** | |

🔵 **Tripod A** moves during the first half of each cycle. 🟠 **Tripod B** moves during the second half.

![Commanded coxa, femur, and tibia angles for one leg of each tripod](media/joint-trajectories.png)

*Commanded joint angles, calculated from the default settings in [`run_demo.m`](simulation/run_demo.m). These are inputs to the simulation, not recorded output.*

The demo prescribes joint positions. Ground contact, forward displacement, and dynamic walking stability are open validation tasks. The URDF joint limits are estimates from typical SG90 servo figures, not measurements. See the [URDF notes](ros/README.md) before using it for motion.

## Lightweight design and structural results

The SolidWorks design uses open lattice features in the leg segments and a perforated body plate to reduce mass. The close-up shows the lattice openings and the solid regions around the joints and servo mounts.

![SolidWorks leg assembly showing open lattice features in the leg segments](media/leg-cad.png)

In the static PLA studies, the **coxa had the lowest factor of safety (4.60)** and the **femur had the largest displacement (1.064 mm)** under the modeled loads.

| PLA component | CAD mass (g) | Peak von Mises stress (MPa) | Max. displacement (mm) | Min. factor of safety |
| --- | ---: | ---: | ---: | ---: |
| Body plate | 160.55 | 0.296 | 0.00503 | 202.9 |
| Coxa | 12.12 | 13.05 | 0.798 | 4.60 |
| Femur | 9.83 | 10.70 | 1.064 | 5.61 |
| Tibia | 7.81 | 0.461 | 0.00582 | 130.3 |

The **estimated PLA structural mass is 339.10 g**, calculated from one body plate and six sets of leg segments using the unrounded CAD masses. This subtotal excludes motors, fasteners, and electronics. A solid reference design would be needed to quantify the mass saved by the lattice.

These are separate static SimulationXpress load cases, using the fixtures and PLA properties documented in the [structural studies](docs/structural-studies). See also the [material comparison](docs/material-comparison.pdf).

## Repository guide

| Path | Contents |
| --- | --- |
| [cad/](cad) | Full robot and single-leg assemblies, with SolidWorks part files |
| [simulation/](simulation) | Simscape model, STEP geometry, imported data, original scripts, and demo launcher |
| [ros/](ros) | URDF, STL meshes, and ROS 1 launch files |
| [docs/](docs) | Poster, material comparison, structural studies, and references |
| [media/](media) | Demo recordings, assembly renders, and simulation figures |
| [tests/](tests) | Automated checks of the URDF joints, files, and standing pose |

To extend the project, see [Contributing](CONTRIBUTING.md) and the [model and gait notes](simulation/README.md). A reuse license is pending confirmation of the sharing rights for the project files.

**Muhammad Mubeen Rubbani** · M2 MMVAI, Université d’Évry Paris-Saclay · Supervised by Dr. Maya Sleiman, with KALYSTA
