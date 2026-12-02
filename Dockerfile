FROM python:3.11-slim

# Устанавливаем Node.js и утилиты для распаковки
RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# ПРИНУДИТЕЛЬНЫЙ СБРОС КЕША (генерирует случайное число при каждой сборке)
RUN echo "СБРОС КЕША: $(cat /proc/sys/kernel/random/uuid)"

# Распаковываем архивы (флаг -o перезаписывает, если уже есть)
RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Ищем файлы и выводим их в логи
RUN echo "--- СПИСОК ФАЙЛОВ ---" && find /app -name "bastionne" -o -name "dahua-p2p-test" && echo "--- КОНЕЦ СПИСКА ---"

# Устанавливаем зависимости
RUN pip install --no-cache-dir aiogram

WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

CMD ["python", "vrenver_admin_v9.py"]
