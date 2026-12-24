
FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc g++ \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY . .
   
EXPOSE 5000

CMD ["gunicorn", "-k", "gthread", "-w", "2", "--threads", "100", "--backlog", "2048", "-b", "0.0.0.0:5000", "server:app"]
0