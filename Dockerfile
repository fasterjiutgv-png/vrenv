FROM python:3.11-slim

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

RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Идем в папку сканера
WORKDIR /app/bastionne_new/bastionne-main

# Удаляем старый бинарник (собранный под Android) и собираем новый под Linux из ВСЕХ файлов
RUN rm -f bastionne && go build -o bastionne .

# Возвращаемся и ставим зависимости
WORKDIR /app
RUN pip install --no-cache-dir aiogram

WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

CMD ["python", "vrenver_admin_v9.py"]
