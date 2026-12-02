FROM python:3.11-slim 

RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN unzip -o bastionne.zip && unzip -o dahua-p2p.zip

# Эта команда покажет нам, как именно распаковались архивы
RUN echo "--- СПИСОК ФАЙЛОВ ---" && find /app -name "bastionne" -o -name "dahua-p2p-test" -o -name "bastionne-main" && echo "--- КОНЕЦ СПИСКА ---"

RUN pip install --no-cache-dir aiogram

WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

# Пока убираем chmod, чтобы не падало. Мы просто запускаем бота.
CMD ["python", "vrenver_admin_v9.py"]
