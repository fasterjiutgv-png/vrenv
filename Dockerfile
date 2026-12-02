FROM python:3.11-slim

# Устанавливаем Go, Node.js, unzip и curl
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

# Сброс кеша сборки
RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

# Распаковываем архивы
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Собираем сканер под Linux
WORKDIR /app/bastionne_new/bastionne-main
RUN rm -f bastionne && go build -o bastionne .

# Устанавливаем Python-зависимости
WORKDIR /app
RUN pip install --no-cache-dir aiogram

# Устанавливаем P2P напрямую из NPM (чтобы не было проблем с tunnel.js)
RUN npm install -g dahua-p2p

WORKDIR /app

CMD ["python", "vrenver_admin_v9.py"]
