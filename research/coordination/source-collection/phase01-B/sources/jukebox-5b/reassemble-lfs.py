"""Reassemble verified official Jukebox files from downloaded LFS chunks.
Noncommercial research only; does not run the models."""
import argparse, hashlib, json
from pathlib import Path
p=argparse.ArgumentParser()
p.add_argument("--parts",type=Path,default=Path(__file__).parent/"lfs-checkpoints")
p.add_argument("--destination",type=Path,default=Path.home()/".cache"/"jukemirlib")
args=p.parse_args()
manifest=json.loads((args.parts/"parts.json").read_text(encoding="utf-8"))
args.destination.mkdir(parents=True,exist_ok=True)
for f in manifest["files"]:
    target=args.destination/f["name"]
    if target.exists():
        with target.open("rb") as src:
            digest=hashlib.file_digest(src,"sha256").hexdigest()
        if target.stat().st_size==f["bytes"] and digest==f["sha256"]:
            print("Verified existing",target); continue
        raise RuntimeError(f"Existing target mismatch: {target}")
    partial=target.with_name(target.name+".part")
    full=hashlib.sha256(); total=0
    with partial.open("xb") as dst:
        for item in f["parts"]:
            sample=hashlib.sha256(); size=0
            with (args.parts/item["name"]).open("rb") as src:
                while block:=src.read(1024*1024):
                    sample.update(block);full.update(block);size+=len(block);dst.write(block)
            if size!=item["bytes"] or sample.hexdigest()!=item["sha256"]:
                raise RuntimeError(f"Part mismatch: {item['name']}")
            total+=size
    if total!=f["bytes"] or full.hexdigest()!=f["sha256"]:
        raise RuntimeError("Reassembled file mismatch")
    partial.rename(target);print("Verified",target)
