"""Prepare the working copy of KUBA for the ASTRA reference calculation.

Steps:
1. Copy the original KUBA code and data from reference/kuba/ to kuba_referenz/
   (reference/ stays untouched, kuba_referenz/ is not in git).
2. Pack the earthquake and precipitation zone folders as .zip files, because
   KUBA.py reads them as "zip://data/....zip!..." but the supervisor's data
   contains unpacked folders. This only changes the file packaging, not the data.
3. Apply the only change to the KUBA code: kuba/a31_gewaesser_massgebend.patch
   (water crossing is decisive for K_6, assumption A31).

Run from the project root (standard library only, any Python works):
    python kuba/setup_kuba_referenz.py
The Python environment kuba_referenz/.venv is created separately
(see kuba/requirements-kuba.txt) and is kept when the copy is refreshed.
"""

import shutil
import subprocess
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "reference" / "kuba"
TARGET = ROOT / "kuba_referenz"
PATCH = ROOT / "kuba" / "a31_gewaesser_massgebend.patch"

# zip file name expected by KUBA.py -> folder in the supervisor's data
ZONE_FOLDERS = {
    "erdbebenzonen.zip": SOURCE / "data" / "erdbebenzonen",
    "niederschlag.zip": SOURCE / "data" / "niederschlag",
}


def copy_kuba() -> None:
    """Replace the code and data in kuba_referenz/ by a fresh copy of the original."""
    TARGET.mkdir(exist_ok=True)
    for item in TARGET.iterdir():
        if item.name == ".venv":
            continue  # keep the separate Python environment
        if item.is_dir():
            shutil.rmtree(item)
        else:
            item.unlink()
    for item in SOURCE.iterdir():
        if item.is_dir():
            shutil.copytree(item, TARGET / item.name)
        else:
            shutil.copy2(item, TARGET / item.name)


def zip_zone_folders() -> None:
    """Pack each zone folder so that 'zip://data/<name>.zip!<Folder>' finds the shapefile."""
    for zip_name, folder in ZONE_FOLDERS.items():
        with zipfile.ZipFile(TARGET / "data" / zip_name, "w", zipfile.ZIP_DEFLATED) as zf:
            for file in folder.rglob("*"):
                if file.is_file():
                    zf.write(file, file.relative_to(folder))


def apply_patch() -> None:
    """Apply the A31 patch to the copy (fails loudly if the original code has changed)."""
    subprocess.run(
        ["git", "apply", "--directory=kuba_referenz", "--unsafe-paths", str(PATCH)],
        cwd=ROOT, check=True)


if __name__ == "__main__":
    copy_kuba()
    zip_zone_folders()
    if PATCH.exists():
        apply_patch()
        print("KUBA copied to kuba_referenz/ and A31 patch applied.")
    else:
        print("KUBA copied to kuba_referenz/ (no patch file found).")
