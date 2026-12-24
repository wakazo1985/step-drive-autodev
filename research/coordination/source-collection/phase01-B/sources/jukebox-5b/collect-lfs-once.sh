#!/usr/bin/env bash
set -euo pipefail
BASE="research/coordination/source-collection/phase01-B/sources/jukebox-5b"
PARTS="$BASE/lfs-checkpoints"
MANIFEST="$BASE/MANIFEST.json"
test ! -e "$PARTS" || { echo "Already exists; inspect remote before rerunning"; exit 1; }
# Need one full (~9.6 GiB) set plus one <=1.9 GB staging copy and margin.
test "$(df --output=avail -B1 . | tail -1)" -ge 13000000000
mkdir -p "$PARTS"
git lfs install --local
git lfs track "$PARTS/*.part"
# Stream one official file into ordered chunks; no second 10GB full copy.
python3 - "$MANIFEST" <<'PY' > "$RUNNER_TEMP/jukebox-inputs.tsv"
import json,sys
m=json.load(open(sys.argv[1]))
for f in m["files"]:
    print(f["name"], f["bytes"], f["sha256"], m["source"]+f["name"], sep="\t")
PY
while IFS=$'\t' read -r name bytes expected url; do
  curl --fail --location --max-time 1500 --silent --show-error "$url" | split -b 1900000000 -d -a 2 --additional-suffix=.part - "$PARTS/$name."
  test "$(cat "$PARTS/$name."*.part | wc -c)" = "$bytes"
  test "$(cat "$PARTS/$name."*.part | sha256sum | cut -d' ' -f1)" = "$expected"
done < "$RUNNER_TEMP/jukebox-inputs.tsv"
python3 - "$MANIFEST" "$PARTS" <<'PY'
import sys,json,pathlib,hashlib
m=json.load(open(sys.argv[1])); p=pathlib.Path(sys.argv[2])
out={"purpose":"Noncommercial STEP DRIVE research only; publisher license alongside this directory. Remote validation status is in workflow run logs.","files":[]}
for f in m["files"]:
    e=dict(f,parts=[])
    for part in sorted(p.glob(f["name"]+".*.part")):
        with open(part,"rb") as fh:
            sha=hashlib.file_digest(fh,"sha256").hexdigest()
        e["parts"].append({"name":part.name,"bytes":part.stat().st_size,"sha256":sha})
    assert sum(x["bytes"] for x in e["parts"])==f["bytes"]
    out["files"].append(e)
(p/"parts.json").write_text(json.dumps(out,indent=2)+"\n")
PY
git add .gitattributes "$PARTS/parts.json"
# Stage and remove only generated working copies, keeping one copy in LFS storage.
for part in "$PARTS/"*.part; do
  hash=$(sha256sum "$part" | cut -d' ' -f1)
  size=$(stat -c%s "$part")
  git add "$part"
  printf 'version https://git-lfs.github.com/spec/v1\noid sha256:%s\nsize %s\n' "$hash" "$size" | cmp - <(git show ":$part")
  rm -- "$part"
done
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
git commit -m 'Collect Jukebox 5B checkpoints via split Git LFS (noncommercial research only)'
test "$(git ls-remote origin refs/heads/main | cut -f1)" = "$(git rev-parse HEAD^)"
mapfile -t hashes < <(python3 -c 'import json,sys;print("\n".join(p["sha256"] for f in json.load(open(sys.argv[1]))["files"] for p in f["parts"]))' "$PARTS/parts.json")
git lfs push --object-id origin "${hashes[@]}"
git push origin HEAD:refs/heads/main
git fetch --depth=1 origin main
test "$(git rev-parse FETCH_HEAD)" = "$(git rev-parse HEAD)"
# Independent remote fetch for each part; recompute each original file's full SHA-256 in order.
python3 - "$PARTS/parts.json" "$PARTS" "$RUNNER_TEMP" <<'PY'
import json,sys,hashlib,pathlib,subprocess
m=json.load(open(sys.argv[1])); directory=sys.argv[2]; cache=pathlib.Path(sys.argv[3])/"verify-jukebox-lfs"
for f in m["files"]:
    full=hashlib.sha256(); total=0
    for p in f["parts"]:
        sha=p["sha256"]; name=p["name"]; path=directory+"/"+name
        pointer=subprocess.check_output(["git","show","FETCH_HEAD:"+path]).decode()
        assert pointer==f"version https://git-lfs.github.com/spec/v1\noid sha256:{sha}\nsize {p['bytes']}\n"
        obj=cache/"objects"/sha[:2]/sha[2:4]/sha
        assert not obj.exists()
        subprocess.check_call(["git","-c","lfs.storage="+str(cache),"lfs","fetch","origin","FETCH_HEAD","--include="+path,"--exclude="])
        part=hashlib.sha256(); count=0
        with obj.open("rb") as data:
            while block:=data.read(1024*1024):
                full.update(block); part.update(block); count+=len(block)
        assert count==p["bytes"] and part.hexdigest()==sha
        total+=count; obj.unlink()
    assert total==f["bytes"] and full.hexdigest()==f["sha256"]
    print(f"Remote reassembly verified: {f['name']} {total} bytes {full.hexdigest()}")
PY
