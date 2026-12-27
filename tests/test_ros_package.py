import math
import re
import xml.etree.ElementTree as ET
from pathlib import Path

import mujoco
import numpy as np
import pytest

PACKAGE = Path(__file__).parents[1] / "ros" / "Hexapod_URDF"
URDF = PACKAGE / "urdf" / "Hexapod_URDF.urdf"
JOINTS = {f"Leg{leg}_{part}" for leg in range(1, 7) for part in ("Coxa", "Femur", "Tibia")}


@pytest.fixture(scope="module")
def model():
    text = URDF.read_text(encoding="utf-8").replace("package://Hexapod_URDF/meshes/", "")
    options = (
        f'<mujoco><compiler meshdir="{(PACKAGE / "meshes").as_posix()}" '
        'strippath="false" fusestatic="false" discardvisual="false"/></mujoco>'
    )
    text = text.replace('name="Hexapod_URDF">', f'name="Hexapod_URDF">{options}', 1)
    return mujoco.MjModel.from_xml_string(text)


def test_every_joint_can_move():
    joints = ET.parse(URDF).getroot().findall("joint")
    assert {joint.get("name") for joint in joints} == JOINTS
    for joint in joints:
        limit = {key: float(value) for key, value in joint.find("limit").attrib.items()}
        assert limit["upper"] - limit["lower"] == pytest.approx(math.pi, abs=1e-3)
        assert limit["effort"] > 0 and limit["velocity"] > 0


def test_referenced_files_exist():
    for path in [URDF, *(PACKAGE / "launch").glob("*.launch")]:
        text = path.read_text(encoding="utf-8")
        for name in re.findall(r"(?:package://Hexapod_URDF|\$\(find Hexapod_URDF\))/([\w./]+)", text):
            assert (PACKAGE / name).is_file(), name


def test_standing_pose_puts_every_foot_below_the_chassis(model):
    data = mujoco.MjData(model)
    for name in JOINTS:
        data.joint(name).qpos = {"Coxa": 0, "Femur": -0.6, "Tibia": -2.1}[name.split("_")[1]]
        low, high = model.joint(name).range
        assert low <= data.joint(name).qpos[0] <= high
    mujoco.mj_forward(model, data)
    feet = []
    for leg in range(1, 7):
        body = model.body(f"Leg{leg}_Tibia").id
        geom = next(g for g in range(model.ngeom) if model.geom_bodyid[g] == body)
        mesh = model.geom_dataid[geom]
        start = model.mesh_vertadr[mesh]
        vertices = model.mesh_vert[start : start + model.mesh_vertnum[mesh]]
        world = vertices @ data.geom_xmat[geom].reshape(3, 3).T + data.geom_xpos[geom]
        feet.append(world[:, 2].min())
    assert max(feet) < -0.01
    assert np.ptp(feet) < 0.03
