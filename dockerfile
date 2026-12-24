
# Python 3.12 base image
FROM python:3.12-slim

# Prevent Python from generating bytecode
ENV PYTHONDONTWRITEBYTECODE=1

# Display Python logs immediately
ENV PYTHONUNBUFFERED=1

# Application directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies first
COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . .

# Application port
EXPOSE 5000

# Start Gunicorn
CMD ["gunicorn", \
     "--worker-class", "gthread", \
     "--workers", "2", \
     "--threads", "100", \
     "--backlog", "2048", \
     "--bind", "0.0.0.0:5000", \
     "server:app"]
