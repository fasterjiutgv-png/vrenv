FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN unzip bastionne.zip && unzip dahua-p2p.zip

RUN pip install --no-cache-dir aiogram

WORKDIR /app/dahua-p2p-test
RUN npm install

WORKDIR /app

RUN chmod +x /app/bastionne_new/bastionne

CMD ["python", "vrenver_admin_v9.py"]
