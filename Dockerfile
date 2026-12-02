FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Распаковываем архивы
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Устанавливаем Python-зависимости
RUN pip install --no-cache-dir aiogram

# Устанавливаем зависимости для скриншотов
WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

# ПРИНУДИТЕЛЬНО ДЕЛАЕМ ФАЙЛ ИСПОЛНЯЕМЫМ (на всякий случай)
RUN chmod +x /app/bastionne_new/bastionne

# Запускаем бота (права выдаем еще раз прямо перед запуском)
CMD ["sh", "-c", "chmod +x /app/bastionne_new/bastionne && python vrenver_admin_v9.py"]
