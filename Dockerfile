# Use an official lightweight Python image
FROM python:3.11-slim

# Prevent Python from writing .pyc files and buffer stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install system dependencies (kept minimal)
RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY certs/ certs/
COPY . .

EXPOSE 5000

# Use Gunicorn as a production WSGI server with 2 worker processes and TLS for local testing
# Note: self-signed certs will trigger browser warnings; this is intended for local testing only.
CMD ["gunicorn", "--certfile", "certs/localhost.crt", "--keyfile", "certs/localhost.key", "--bind", "0.0.0.0:5000", "--workers", "2", "app:app"]
