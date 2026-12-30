#!/usr/bin/env python3
"""Reduce the high-poly Poly Haven tree for real-time desktop and Web builds."""
import argparse
import bpy
import os


def parse_args():
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", required=True)
    parser.add_argument("--output", required=True)
    return parser.parse_args(bpy.context.argv[bpy.context.argv.index("--") + 1:])


def main():
    args = parse_args()
    source = os.path.abspath(args.input)
    destination = os.path.abspath(args.output)
    if not os.path.isfile(source):
        raise RuntimeError(f"Tree source model is missing: {source}")

    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=source)
    mesh_objects = [obj for obj in bpy.context.scene.objects if obj.type == "MESH"]
    if not mesh_objects:
        raise RuntimeError("Imported tree contains no mesh objects")

    before = sum(len(obj.data.polygons) for obj in mesh_objects)
    for obj in mesh_objects:
        face_count = len(obj.data.polygons)
        if face_count <= 1500:
            continue
        target_faces = min(30000, max(1500, int(face_count * 0.012)))
        ratio = min(1.0, target_faces / float(face_count))
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        modifier = obj.modifiers.new(name="Runtime_LowPoly", type="DECIMATE")
        modifier.decimate_type = "COLLAPSE"
        modifier.ratio = ratio
        bpy.ops.object.modifier_apply(modifier=modifier.name)
        obj.select_set(False)

    after = sum(len(obj.data.polygons) for obj in mesh_objects)
    if after <= 0 or after >= before:
        raise RuntimeError(f"Tree optimization did not reduce geometry ({before} -> {after})")

    os.makedirs(os.path.dirname(destination), exist_ok=True)
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.export_scene.gltf(
        filepath=destination,
        export_format="GLB",
        export_apply=True,
        export_materials="EXPORT",
        export_image_format="AUTO",
    )
    if not os.path.isfile(destination) or os.path.getsize(destination) < 1024:
        raise RuntimeError("Optimized GLB was not written")
    print(f"Tree optimized: {before} -> {after} polygons ({after / before:.1%}); {os.path.getsize(destination)} bytes")


if __name__ == "__main__":
    main()
