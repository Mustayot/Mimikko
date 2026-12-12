# tools/assets

Asset-format tooling and the browser Live2D viewer. Nothing under this
directory contains game assets: models, textures, motions and voice audio stay
in the local archive, outside Git.

## Contents

| Path | Kind | Purpose |
|---|---|---|
| `live2d-serve.py` | own code | Static server that serves the viewer and mounts a model directory at `/model`, generating the model manifest the viewer consumes. |
| `live2d-viewer/index.html` | own code | Viewer shell and UI, driven entirely by `/model-manifest.json`. |
| `live2d-viewer/voice.js` | own code | Voice, motion and lip-sync playback against the model mounted by the server. |
| `live2d-viewer/lib/` | third-party, **not** in Git | Runtime libraries, fetched by the user (see below). |

## The three-way split of the legacy `live2d-viewer/` tree

The legacy tree held 568 files. They fall into three groups, and only the first
one belongs in the repository.

### 1. Own code - kept

| File | Why it is ours |
|---|---|
| `index.html` | The viewer itself: canvas setup, model fitting, manifest-driven UI. Rewritten to read every path from the manifest. |
| `voice.js` | Audio + lip-sync + per-voice motion logic, including the zero-padded `mNN` fallback naming. |
| `live2d-serve.py` | Replaces the old one-shot `serve.py`, which served one hardcoded absolute directory and had no model mounting and no manifest. |

`patch_model3.py` is **not** kept: it rewrote two fixed `model3.json` files in
place to inject a `Motions` block, which is redundant now that the viewer
registers motions from the manifest, and it destroyed the archived model files.
The lead archives it with the other rejects.

### 2. Third-party libraries - never vendored

These are other people's code. Keep them out of the repository and fetch them
into `live2d-viewer/lib/` locally (the directory is ignored by Git):

| File | Package | Version | Licence |
|---|---|---|---|
| `live2d.min.js` | Live2D Cubism SDK 2 for Web (core) | version string absent from the bundle `[unverified]` | Live2D Proprietary Software License - not redistributable |
| `live2dcubismcore.min.js` | Live2D Cubism Core (Cubism 4 era) | header says `(C) 2019 Live2D Inc.`; exact version `[unverified]` | Live2D Proprietary Software License - not redistributable |
| `pixi6.min.js` | `pixi.js` | 6.5.10 `[verified]` (banner in the bundle) | MIT |
| `pixi-live2d-display.min.js` | `pixi-live2d-display` | 0.4.0 `[verified]` (banner in the bundle) | MIT |

`pixi.min.js` (pixi.js 7.4.2) and `pixi-live2d-display.full.min.js` are not
referenced by `index.html`; they were dead weight in the legacy tree and are
archived, not kept.

Fetch the open-source ones with npm (pin the versions, do not commit the result):

```
npm pack pixi.js@6.5.10
tar -xf pixi.js-6.5.10.tgz
cp package/dist/browser/pixi.min.js  tools/assets/live2d-viewer/lib/pixi6.min.js

npm pack pixi-live2d-display@0.4.0
tar -xf pixi-live2d-display-0.4.0.tgz
cp package/dist/index.min.js         tools/assets/live2d-viewer/lib/pixi-live2d-display.min.js
```

The two Live2D core bundles are **not** on npm and may not be redistributed.
Obtain them from the official Live2D Cubism SDK download under the terms of the
Live2D Proprietary Software Licence, and keep them next to the models in the
local archive rather than in the repository. `live2d-serve.py --check` reports
which lib files are missing.

### 3. Copyrighted game data - local archive only

Never committed, never copied into the repository:

* `.moc` / `.moc3` model data
* `*.2048/texture_*.png` textures
* `*.model3.json`, `*.physics3.json`, `*.motion3.json`, `*.hitarea.json`
* `audios/*.ogg` voice audio, `lipSyncs/*.txt`, `meta.mko`, `modules/*.mkai`
* the legacy `model/` directory as a whole (559 files, 44 MB)

The lead moves the legacy `live2d-viewer/model/` tree to the local archive. Keep
its internal layout, because the viewer and the server expect it unchanged.

## Serving the viewer against archived models

```
# 1. models live outside the repo, for example:
#      <local-archive>/live2d-model/clothes/miruku2-default-blue/miruku2_default.model3.json
#      <local-archive>/live2d-model/accompany/miruku2/pomodoro-miruku2.model3.json
#      <local-archive>/live2d-model/voice/audios/1.ogg ...
# 2. validate the layout and print the discovered manifest:
python tools/assets/live2d-serve.py --check --model-dir <local-archive>/live2d-model

# 3. serve it:
python tools/assets/live2d-serve.py --model-dir <local-archive>/live2d-model --port 8777
# then open http://127.0.0.1:8777/
```

`--model-dir` is mandatory and is the only place a model path is configured.
Anything under it is reachable at `/model/...`; the viewer never hardcodes one.
`--check` exits non-zero when the directory holds no `*.model3.json`, so it can
be used as a pre-flight check in a script.

The server binds loopback by default; `--allow-lan` exposes the model data on
all interfaces and should only be used on a trusted network.

### Manifest contract

`GET /model-manifest.json` is generated on every request by scanning the model
directory. It is the only interface between the data and the viewer.

```json
{
  "models": [
    {
      "id": "clothes:miruku2-default-blue:miruku2_default",
      "label": "clothes/miruku2-default-blue",
      "file": "clothes/miruku2-default-blue/miruku2_default.model3.json",
      "motions": { "Idle": [ { "name": "idle01", "file": "motions/idle01.motion3.json" } ] },
      "hitAreas": ["tap_head", "tap_face"]
    }
  ],
  "voice": {
    "dir": "voice",
    "audio": ["1", "2", "3"],
    "motions": ["m01", "m02"],
    "lipSyncs": ["1", "2"]
  }
}
```

`motions` and `hitAreas` come from the model's own `model3.json`. `voice` is
`null` when no `voice/` directory sits next to the models. Reported on the
current archive: 2 models, `hitAreas=8` for the default outfit, 162 audio ids,
74 voice motions, 120 lip sync tracks `[verified]` (`--check` run).

## Verification status

| Item | Status |
|---|---|
| `live2d-serve.py --check` on the archived model tree | `[verified]` - prints 2 models with motion groups and the voice census |
| `live2d-serve.py` HTTP serving (`/`, `/model-manifest.json`, `/voice.js`, `/model/...`, traversal attempt rejected) | `[verified]` - exercised with HTTP GET against a live server |
| `live2d-serve.py --check` on a directory with no `*.model3.json` | `[verified]` - exits 1 with an explanatory message |
| `index.html` / `voice.js` rendering in a browser | `[unverified]` - no browser is available in this environment; the files were only served and syntax-checked by reading. The manifest format they consume is the one verified above. |

## Sources

* `tools/assets/live2d-serve.py`
* `tools/assets/live2d-viewer/index.html`, `tools/assets/live2d-viewer/voice.js`
* Legacy tree (read-only input): `tools/assets/live2d-viewer/model/**`,
  `tools/assets/live2d-viewer/lib/*.min.js`, `tools/assets/live2d-serve.py`
* Library versions: banners inside `lib/pixi6.min.js` (6.5.10) and
  `lib/pixi-live2d-display.min.js` (`VERSION="0.4.0"`)
