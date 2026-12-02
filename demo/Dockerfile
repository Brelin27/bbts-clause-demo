FROM node:22-slim AS frontend
WORKDIR /build/frontend
COPY frontend/package*.json ./
RUN npm ci
COPY frontend ./
COPY packages ../packages
RUN npm run build

FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PYTHONPATH=/app/backend
WORKDIR /app
COPY backend/requirements.in backend/requirements.txt backend/
RUN pip install --no-cache-dir -r backend/requirements.txt
RUN useradd --create-home --uid 10001 ipbot && mkdir -p /data/documents && chown ipbot:ipbot /data/documents
COPY backend backend
COPY demo demo
COPY --from=frontend /build/frontend/dist /app/frontend/dist
USER ipbot
CMD ["bash", "demo/start.sh"]
