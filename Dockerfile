FROM python:3.13-alpine

ENV PYTHONUNBUFFERED=1 \
  PYTHONDONTWRITEBYTECODE=1 \
  PATH="/opt/venv/bin:$PATH" \
  STORAGE_PATH="/app/storage"

WORKDIR /app

COPY requirements.txt .
RUN python -m venv /opt/venv && \
  pip install --no-cache-dir --upgrade pip && \
  pip install --no-cache-dir -r requirements.txt

RUN adduser -D -u 1000 appuser && \
  mkdir -p ${STORAGE_PATH} && \
  chown -R appuser:appuser /app

COPY --chown=appuser:appuser rWeb_server.py .

USER appuser

EXPOSE 5000

VOLUME ["/app/storage", "/home/appuser/.reticulum"]

ENTRYPOINT ["python3", "rWeb_server.py", "--storage=${STORAGE_PATH}"]