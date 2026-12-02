FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN pip install --no-cache-dir aiogram
CMD ["python", "vrenver_admin_v9.py"]
