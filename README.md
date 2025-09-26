# Flask Hello World

This is a minimal Flask "Hello, World!" app.

Quick start (PowerShell on Windows):

```powershell
# create a venv
python -m venv .venv
# activate
.\.venv\Scripts\Activate
# install deps
python -m pip install -r requirements.txt
# run tests
python -m pytest -q
# run the app
$env:FLASK_APP = "app.py"; flask run --host=0.0.0.0
```

Or directly:

```powershell
python app.py
```

Open http://localhost:5000 to see "Hello, World!".
SSL / HTTPS (local testing)

This project includes a self-signed certificate for localhost in the `certs/` folder. The cert is for local testing only and will cause browser warnings.

Generate or recreate certs (optional)

```powershell
# if you need to regenerate certs (requires openssl)
cd .\certs
"C:\Program Files\OpenSSL-Win64\bin\openssl.exe" req -x509 -nodes -days 365 -newkey rsa:2048 -keyout localhost.key -out localhost.crt -config openssl.cnf
cd ..
```

Run Flask dev server with SSL (local)

```powershell
# run directly from Python using the built-in dev server with SSL
python app.py
# or, using flask run (set FLASK_APP and provide cert/key)
$env:FLASK_APP = "app.py"
flask run --cert=certs/localhost.crt --key=certs/localhost.key --host=0.0.0.0
```

# Flask Hello World

Minimal Flask "Hello, World!" app with optional local TLS support and Docker examples.

Contents

- `app.py` — Flask app
- `certs/` — self-signed localhost cert/key + OpenSSL config
- `Dockerfile` — image that can run Gunicorn with TLS (for quick testing)
- `Dockerfile.web` — app image (no TLS) intended to be fronted by Nginx
- `nginx/default.conf` and `docker-compose.yml` — Nginx TLS termination + app (local dev)

Quick start (PowerShell on Windows)

```powershell
# create a venv
python -m venv .venv
# activate
.\.venv\Scripts\Activate
# install deps
python -m pip install -r requirements.txt
# run tests
python -m pytest -q
```

Run locally (dev server)

```powershell
docker build -t flask-hello:tls .
# run (exposes https://localhost:5000)
docker run --rm -p 5000:5000 flask-hello:tls
```

Regenerate or create TLS certs (optional)

The repo includes a self-signed cert for `localhost` under `certs/`. To recreate it (requires OpenSSL on Windows):

```powershell
cd .\certs
"C:\Program Files\OpenSSL-Win64\bin\openssl.exe" req -x509 -nodes -days 365 -newkey rsa:2048 -keyout localhost.key -out localhost.crt -config openssl.cnf
cd ..
```

Run Flask dev server with SSL (quick local testing)

```powershell
# run directly from Python using the built-in dev server with SSL
# (app.py already supports running with ssl_context when run directly)
python app.py
# or, using flask run
$env:FLASK_APP = "app.py"
flask run --cert=certs/localhost.crt --key=certs/localhost.key --host=0.0.0.0
# Open: https://localhost:5000  (browser will warn due to self-signed cert)
```

Run Docker image with TLS (simple, quick test)

This image uses Gunicorn with `--certfile`/`--keyfile` so the container serves HTTPS directly (self-signed cert; for quick local testing only).

```powershell
# build the TLS-enabled image
docker build -t flask-hello:tls .
# run (https://localhost:5000)
docker run --rm -p 5000:5000 flask-hello:tls
```

Run with Nginx terminating TLS (recommended local setup)

Compose spins up:

- `app` (built from `Dockerfile.web`, runs Gunicorn without TLS)
- `nginx` (terminates TLS, proxies to `app`)

```powershell
# build and start (detached)
docker compose up --build -d
# tail logs
docker compose logs -f
# stop & remove
docker compose down
# Open: https://localhost:5000 (Nginx serves TLS, proxies to app)
```

Notes and recommendations

- The included cert is self-signed and intended for development only. Browsers will warn.
- For production: obtain a CA-signed certificate (Let's Encrypt, commercial CA) and terminate TLS at a reverse proxy/load balancer.
- I recommend using the Docker Compose + Nginx setup for a closer-to-production local environment.
- Optional improvements you can add: healthchecks, running the app container as non-root, smaller final image, and automated cert generation.

If you want, I can add a `Makefile` or convenience scripts to simplify the common commands above (build/run/test).

Notes

- The certificate is self-signed and intended for local development only. Browsers will warn; you can safely proceed for testing.
- For production, terminate TLS at a proper reverse proxy or use a real CA-signed certificate.
