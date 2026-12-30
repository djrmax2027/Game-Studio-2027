#!/usr/bin/env python3
"""Fetch small, licensed Poly Haven assets required by the Godot visual build."""
import json
import os
import pathlib
import urllib.request

API = "https://api.polyhaven.com"
USER_AGENT = "OUltimoAcampamento/1.1 (https://github.com/djrmax2027/Game-Studio-2027; Godot game asset pipeline)"
ROOT = pathlib.Path("game/assets/polyhaven")
TEXTURES = {
    "forrest_ground_01": ("forest_ground", ("Diffuse", "Rough", "nor_gl")),
    "mud_forest": ("mud_forest", ("Diffuse", "Rough", "nor_gl")),
    "bark_brown_01": ("bark_brown", ("Diffuse", "Rough", "nor_gl")),
    "leafy_grass": ("leafy_grass", ("Diffuse", "Rough", "nor_gl")),
}
MODELS = {
    "tree_small_02": "tree_small_02",
    "tree_stump_01": "forest_stump",
}


def request(url):
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=90) as response:
        return response.read()


def get_json(url):
    return json.loads(request(url).decode("utf-8"))


def save_url(url, destination):
    destination = pathlib.Path(destination)
    destination.parent.mkdir(parents=True, exist_ok=True)
    data = request(url)
    if len(data) < 1024:
        raise RuntimeError(f"Downloaded file is unexpectedly small: {destination}")
    destination.write_bytes(data)
    print(f"Downloaded {destination} ({len(data)} bytes)")


def safe_relative_path(value):
    parts = pathlib.PurePosixPath(value.replace("\\\\", "/")).parts
    if not parts or any(part in ("", ".", "..") for part in parts):
        raise RuntimeError(f"Unsafe model dependency path: {value}")
    return pathlib.Path(*parts)


def find_model_record(node):
    if isinstance(node, dict):
        url = node.get("url")
        if isinstance(url, str) and url.lower().split("?", 1)[0].endswith((".gltf", ".glb")):
            return node
        for value in node.values():
            found = find_model_record(value)
            if found:
                return found
    elif isinstance(node, list):
        for value in node:
            found = find_model_record(value)
            if found:
                return found
    return None


def download_model(asset_id, folder_name):
    files = get_json(f"{API}/files/{asset_id}")
    record = find_model_record(files)
    if not record:
        raise RuntimeError(f"Poly Haven did not provide a glTF/GLB file for {asset_id}")
    url = record["url"]
    extension = ".glb" if url.lower().split("?", 1)[0].endswith(".glb") else ".gltf"
    folder = ROOT / "models" / folder_name
    main_file = folder / f"{folder_name}{extension}"
    save_url(url, main_file)
    dependencies = record.get("include", {})
    for relative_name, info in dependencies.items():
        if not isinstance(info, dict) or not info.get("url"):
            continue
        relative = safe_relative_path(relative_name)
        save_url(info["url"], folder / relative)
    return main_file.as_posix()


def main():
    ROOT.mkdir(parents=True, exist_ok=True)
    manifest = [
        "O Último Acampamento — external asset manifest",
        "Textures and 3D models downloaded from Poly Haven public API.",
        "Poly Haven assets are CC0; API use is credited as requested by Poly Haven.",
        "API: https://api.polyhaven.com | Library: https://polyhaven.com",
        "",
    ]
    for asset_id, (folder_name, map_names) in TEXTURES.items():
        data = get_json(f"{API}/files/{asset_id}")
        folder = ROOT / folder_name
        for map_name in map_names:
            variants = data.get(map_name, {}).get("1k", {}).get("jpg", {})
            if not variants.get("url"):
                raise RuntimeError(f"Missing 1K JPG {map_name} map for {asset_id}")
            suffix = {"Diffuse": "diff", "Rough": "rough", "nor_gl": "nor_gl"}[map_name]
            save_url(variants["url"], folder / f"{folder_name}_{suffix}.jpg")
        manifest.append(f"Texture: {asset_id} -> {folder_name} (1K JPG, CC0)")

    for asset_id, folder_name in MODELS.items():
        model_path = download_model(asset_id, folder_name)
        manifest.append(f"Model: {asset_id} -> {model_path} (Poly Haven, CC0)")

    (ROOT / "ASSET_CREDITS.txt").write_text("\\n".join(manifest) + "\\n", encoding="utf-8")
    required = [
        ROOT / "forest_ground" / "forest_ground_diff.jpg",
        ROOT / "mud_forest" / "mud_forest_diff.jpg",
        ROOT / "bark_brown" / "bark_brown_diff.jpg",
        ROOT / "leafy_grass" / "leafy_grass_diff.jpg",
    ]
    for path in required:
        if not path.is_file() or path.stat().st_size < 1024:
            raise RuntimeError(f"Required texture missing after download: {path}")
    if not list((ROOT / "models" / "tree_small_02").glob("tree_small_02.gltf")) and not list((ROOT / "models" / "tree_small_02").glob("tree_small_02.glb")):
        raise RuntimeError("Required tree model was not downloaded")
    print("All required Poly Haven assets downloaded and verified.")


if __name__ == "__main__":
    main()
