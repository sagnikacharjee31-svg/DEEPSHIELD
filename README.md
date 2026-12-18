---
title: DeepShield
emoji: 🛡️
sdk: docker
app_port: 7860
---
# DeepShield

AI-image / deepfake detector. FastAPI backend (`backend/`, 4 Hugging Face models) and a single-file React UI (`index.html`).

## Run locally
Double-click `run.bat`, or:

    pip install -r requirements.txt
    uvicorn backend.main:app --port 8000      # then open http://127.0.0.1:8000

## Deploy (two parts)
The backend needs PyTorch and several GB of models, so it cannot run on Vercel. Frontend and backend are deployed separately.

**1. Backend -> Hugging Face Space (Docker)**
Create a Space with SDK = Docker and push this repo to it (the `Dockerfile` is at the root).
In the Space: Settings -> Variables -> add `DEEPSHIELD_ORIGINS` = your Vercel URL (e.g. `https://your-app.vercel.app`, no trailing slash).
Backend URL: `https://<user>-<space>.hf.space`.

**2. Frontend -> Vercel**
Edit line 3 of `frontend/index.html` and set `window.DEEPSHIELD_API` to the backend URL.
In Vercel: Root Directory = `frontend`, Framework Preset = Other, no build command.

If you change `index.html` at the root, copy the change into `frontend/index.html` (keep the `DEEPSHIELD_API` line).

History and uploads on a free Space are temporary (wiped on restart). There are no user accounts.

## Environment variables (backend)
| Name | Purpose | Default |
|---|---|---|
| `DEEPSHIELD_HOSTS` | allowed Host headers, comma separated (`*` = any) | `127.0.0.1,localhost,testserver` |
| `DEEPSHIELD_ORIGINS` | allowed browser origins (your Vercel URL) | none |
| `DEEPSHIELD_DB` | SQLite path (uploads saved next to it) | `./deepshield.db` |
| `DEEPSHIELD_MODELS` | `huggingface_id:kind,...` | 4 default models |

See `AUDIT.md` and `tools/benchmark.py` for calibration and testing.
