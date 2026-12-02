# Берем базовый образ Python
FROM python:3.11-slim

# Устанавливаем утилиты для распаковки zip, Node.js и curl
RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# Создаем рабочую папку
WORKDIR /app

# Копируем весь наш проект в контейнер
COPY . .

# Распаковываем архивы, которые ты загрузил
RUN unzip bastionne.zip && unzip dahua-p2p.zip

# Устанавливаем Python-зависимости
RUN pip install --no-cache-dir aiogram

# Заходим в папку P2P и устанавливаем зависимости Node.js
WORKDIR /app/dahua-p2p-test
RUN npm install

# Возвращаемся в главную папку
WORKDIR /app

# Делаем файл сканера исполняемым (чтобы он мог запускаться)
RUN chmod +x /app/bastionne_new/bastionne-main/bastionne
RUN ls -R /app
# Команда запуска бота
CMD ["python", "vrenver_admin_v9.py"]
