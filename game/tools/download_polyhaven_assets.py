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
    with open(os.path.join(root, "ASSET_CREDITS.txt"), "w", encoding="utf-8") as credits:
        credits.write("PBR textures: Poly Haven (https://polyhaven.com), CC0.\n")
        credits.write("Assets: forrest_ground_01, mud_forest, bark_brown_01.\n")
        credits.write("Downloaded at 1K JPG resolution for mobile-friendly rendering.\n")
        credits.write("\n".join(manifest) + "\n")
    print("Poly Haven PBR texture download completed.")

if __name__ == "__main__":
    main()
