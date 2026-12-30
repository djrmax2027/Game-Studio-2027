#!/usr/bin/env python3
"""Download lightweight CC0 PBR texture sets from Poly Haven for the game build."""
import json
import os
import urllib.request

BASE = "https://api.polyhaven.com"
HEADERS = {"User-Agent": "OUltimoAcampamento/1.0 (https://github.com/djrmax2027/Game-Studio-2027; game asset pipeline)"}
ASSETS = {
    "forrest_ground_01": "forest_ground",
    "mud_forest": "mud_forest",
    "bark_brown_01": "bark_brown",
    "leafy_grass": "leafy_grass",
}
MAPS = {"Diffuse": "diff", "Rough": "rough", "nor_gl": "nor_gl"}

def get_json(url):
    request = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(request, timeout=45) as response:
        return json.loads(response.read().decode("utf-8"))

def download(url, destination):
    request = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(request, timeout=90) as response, open(destination, "wb") as output:
        output.write(response.read())
    if os.path.getsize(destination) < 1024:
        raise RuntimeError("Downloaded texture is unexpectedly small: " + destination)


def safe_relative_path(path):
    parts = [part for part in path.replace("\\", "/").split("/") if part not in ("", ".")]
    if not parts or any(part == ".." for part in parts):
        raise RuntimeError("Unsafe Poly Haven dependency path: " + path)
    return os.path.join(*parts)

def find_gltf_record(node):
    if isinstance(node, dict):
        url = node.get("url")
        if isinstance(url, str) and url.lower().split("?", 1)[0].endswith((".gltf", ".glb")):
            return node
        for value in node.values():
            found = find_gltf_record(value)
            if found:
                return found
    elif isinstance(node, list):
        for value in node:
            found = find_gltf_record(value)
            if found:
                return found
    return None

def download_polyhaven_model(asset_id, folder_name, root):
    data = get_json(f"{BASE}/files/{asset_id}")
    record = find_gltf_record(data)
    if not record:
        raise RuntimeError(f"No glTF/GLB download found for model {asset_id}")
    folder = os.path.join(root, "models", folder_name)
    os.makedirs(folder, exist_ok=True)
    url = record["url"]
    extension = ".glb" if url.lower().split("?", 1)[0].endswith(".glb") else ".gltf"
    main_name = "forest_stump" + extension
    download(url, os.path.join(folder, main_name))
    includes = record.get("include", {})
    for relative_path, info in includes.items():
        if not isinstance(info, dict) or not info.get("url"):
            continue
        safe_path = safe_relative_path(relative_path)
        destination = os.path.join(folder, safe_path)
        os.makedirs(os.path.dirname(destination), exist_ok=True)
        download(info["url"], destination)
    return f"res://assets/polyhaven/models/{folder_name}/{main_name}"


ASSET_MODELS = {"tree_stump_01": "forest_stump"}
EXTERNAL_MODELS = {
    "forest_oak": "https://stuffin3d.com/assets/mediterranean-pedunculate-oak.glb",
    "jungle_rainforest_tree": "https://mint.gg/free-3d-models/download/jungle-rainforest-tree.glb",
    "tree_fern": "https://tevy.dev/models/tree-fern/v1/lod1.glb",
}


def main():
    root = os.path.join("game", "assets", "polyhaven")
    os.makedirs(root, exist_ok=True)
    manifest = []
    for asset_id, folder_name in ASSETS.items():
        data = get_json(f"{BASE}/files/{asset_id}")
        folder = os.path.join(root, folder_name)
        os.makedirs(folder, exist_ok=True)
        for api_map, suffix in MAPS.items():
            variants = data.get(api_map, {}).get("1k", {}).get("jpg", {})
            if not variants or "url" not in variants:
                raise RuntimeError(f"Missing 1k JPG map {api_map} for {asset_id}")
            filename = f"{folder_name}_{suffix}.jpg"
            destination = os.path.join(folder, filename)
            download(variants["url"], destination)
            manifest.append(f"{asset_id} | {api_map} | 1K JPG | CC0 | {filename}")
            print("Downloaded", destination, os.path.getsize(destination), "bytes")
    model_paths = {}
    for folder_name, url in EXTERNAL_MODELS.items():
        folder = os.path.join(root, "models", folder_name)
        os.makedirs(folder, exist_ok=True)
        destination = os.path.join(folder, folder_name + ".glb")
        download(url, destination)
        model_paths[folder_name] = f"res://assets/polyhaven/models/{folder_name}/{folder_name}.glb"
        source_label = {
            "forest_oak": "Stuffin3D Mediterranean Pedunculate Oak",
            "jungle_rainforest_tree": "Mint Jungle Rainforest Tree (CC0 1.0)",
            "tree_fern": "tevy Tree Fern LOD1 (CC0 1.0)",
        }.get(folder_name, folder_name)
        manifest.append(f"{source_label} | GLB | CC0 | {model_paths[folder_name]}")
        print("Downloaded licensed model", destination, os.path.getsize(destination), "bytes")
    for asset_id, folder_name in ASSET_MODELS.items():
        model_paths[folder_name] = download_polyhaven_model(asset_id, folder_name, root)
        manifest.append(f"{asset_id} | glTF | 1K/available | CC0 | {model_paths[folder_name]}")
        print("Downloaded model", model_paths[folder_name])
    with open(os.path.join(root, "ASSET_CREDITS.txt"), "w", encoding="utf-8") as credits:
        credits.write("PBR textures: Poly Haven (https://polyhaven.com), CC0.\n")
        credits.write("Assets: forrest_ground_01, mud_forest, bark_brown_01.\n")
        credits.write("Jungle Rainforest Tree: Mint, CC0 1.0.\n")
        credits.write("Tree Fern LOD1: tevy.dev, CC0 1.0.\n")
        credits.write("Mediterranean Pedunculate Oak: Stuffin3D source; retain source license with asset.\n")
        credits.write("Downloaded at 1K JPG resolution for mobile-friendly rendering.\n")
        credits.write("\n".join(manifest) + "\n")
    print("Poly Haven PBR texture download completed.")

if __name__ == "__main__":
    main()
