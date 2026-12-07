FROM python:3.12.16-slim-bookworm

LABEL org.opencontainers.image.authors="Carlos"
LABEL org.opencontainers.image.version="1.0"
LABEL org.opencontainers.image.description="Python app for CI/CD learning"
LABEL org.opencontainers.image.source="https://github.com/carlosalg/DEMO-jira-github-integration-test"

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]