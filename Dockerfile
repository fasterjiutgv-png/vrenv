FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Принудительный сброс кеша (чтобы Railway точно пересобрал)
RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

# Распаковка
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Даем права на запуск сканеру (ТЕПЕРЬ ПУТЬ ТОЧНЫЙ!)
RUN chmod +x /app/bastionne_new/bastionne-main/bastionne

# Ставим Python-зависимости
RUN pip install --no-cache-dir aiogram

# Ставим зависимости для скриншотов
WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

CMD ["python", "vrenver_admin_v9.py"]
