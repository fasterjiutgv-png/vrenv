# Используем образ с Go и Python
FROM golang:1.21-bullseye

# Устанавливаем Python, Node.js и утилиты
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Принудительный сброс кеша
RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

# Распаковываем архивы
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Собираем сканер заново под Linux
WORKDIR /app/bastionne_new/bastionne-main
RUN go build -o bastionne main.go

# Возвращаемся в корень, ставим Python-зависимости
WORKDIR /app
RUN pip3 install --no-cache-dir aiogram

# Ставим зависимости для скриншотов
WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

CMD ["python3", "vrenver_admin_v9.py"]
