#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY'
import os, zipfile
z=zipfile.ZipFile("cleanloop-ai-source.html.zip")
for name in z.namelist():
    path=os.path.join("app", name.replace("\\", "/"))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f: f.write(z.read(name))
PY
npm ci --prefix app
npm run build --prefix app
