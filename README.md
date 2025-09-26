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

Run the Docker image with TLS (local testing)

```powershell
# build
docker build -t flask-hello:tls .
# run (exposes https://localhost:5000)
docker run --rm -p 5000:5000 flask-hello:tls
```

Notes

- The certificate is self-signed and intended for local development only. Browsers will warn; you can safely proceed for testing.
- For production, terminate TLS at a proper reverse proxy or use a real CA-signed certificate.
