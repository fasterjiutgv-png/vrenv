# Берем чистый Python образ
FROM python:3.11-slim

# Устанавливаем Node.js, Go, unzip и curl
RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    wget \
    golang-go \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Сброс кеша
RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

# Распаковка
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Сборка сканера
WORKDIR /app/bastionne_new/bastionne-main
RUN go build -o bastionne main.go

# Установка питон-зависимостей
WORKDIR /app
RUN pip install --no-cache-dir aiogram

# Установка зависимостей P2P
WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

CMD ["python", "vrenver_admin_v9.py"]
