FROM python:3.11-slim
WORKDIR /app
COPY pyproject.toml README.md /app/
COPY src /app/src
RUN pip install --no-cache-dir ".[docling]"
CMD ["uvicorn", "claim_pilot_ai.api.main:app", "--host", "0.0.0.0", "--port", "9020"]
