"""Export the uploaded Sketchfab FBX's rest mesh as a VISE prop OBJ."""
import argparse
import io
import shutil
import sys
import tempfile
from pathlib import Path
from zipfile import ZipFile

import bpy


MATERIALS = {"Body_Mat": "body", "Other_Mat": "details"}


def export_obj(mesh_object, target):
    mesh = mesh_object.data
    world = mesh_object.matrix_world
    normal_matrix = world.to_3x3().inverted().transposed()
    positions = [world @ v.co for v in mesh.vertices]
    floor = min(v.z for v in positions)
    mesh.calc_loop_triangles()
    names = [MATERIALS[m.name] for m in mesh.materials]
    corners = mesh.corner_normals
    normal_ids = {}
    loop_normal_ids = []
    for corner in corners:
        n = (normal_matrix @ corner.vector).normalized()
        normal = (-n.x, -n.y, n.z)
        rounded = tuple(round(v, 6) for v in normal)
        loop_normal_ids.append(normal_ids.setdefault(rounded, len(normal_ids) + 1))

    with target.open("x", encoding="ascii", newline="\n") as out:
        out.write("# PBR Velociraptor (Animated) by Ferocious Industries, CC BY 4.0\n")
        out.write("# https://sketchfab.com/3d-models/pbr-velociraptor-animated-8f1744af7b0847a2aabe3df90be802f0\n")
        out.write("# Rest mesh only, rotated 180 degrees about Z, grounded, scaled to 70%, palette materials.\n")
        for v in positions:
            out.write(f"v {-v.x*.7:.6f} {-v.y*.7:.6f} {(v.z-floor)*.7:.6f}\n")
        for x, y, z in normal_ids:
            out.write(f"vn {x:.6f} {y:.6f} {z:.6f}\n")
        for i, name in enumerate(names):
            out.write(f"usemtl {name}\n")
            for tri in mesh.loop_triangles:
                if tri.material_index != i:
                    continue
                face = " ".join(
                    f"{v+1}//{loop_normal_ids[loop]}"
                    for v, loop in zip(tri.vertices, tri.loops)
                )
                out.write(f"f {face}\n")
    print(f"{target}: {len(positions)} vertices, {len(mesh.loop_triangles)} triangles")
    print("Bounds in metres (max span X/Y/Z):", [
        round(.7 * (max(v[axis] for v in positions) - min(v[axis] for v in positions)), 3)
        for axis in range(3)
    ])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("output_obj", type=Path)
    args = parser.parse_args(sys.argv[sys.argv.index("--") + 1:])
    if args.output_obj.exists():
        parser.error(f"{args.output_obj} already exists")

    bpy.ops.wm.read_factory_settings(use_empty=True)
    with tempfile.TemporaryDirectory() as work, ZipFile(args.archive) as source:
        fbx = Path(work) / "Raptor_Animated_FBX.fbx"
        with ZipFile(io.BytesIO(source.read("source/RaptorSF.zip"))) as inner:
            with inner.open("Raptor/Raptor_Animated_FBX.fbx") as raw, fbx.open("wb") as file:
                shutil.copyfileobj(raw, file)
        bpy.ops.import_scene.fbx(filepath=str(fbx), use_anim=False)
    mesh = bpy.data.objects.get("Retopo")
    if mesh is None or mesh.type != "MESH" or len(mesh.data.vertices) != 7844:
        raise ValueError("Expected the Retopo mesh from the uploaded Sketchfab FBX")
    export_obj(mesh, args.output_obj)


if __name__ == "__main__":
    main()
