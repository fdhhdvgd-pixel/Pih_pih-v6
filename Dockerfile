FROM python:3.11-slim

WORKDIR /app

# Устанавливаем зависимости
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем исходники бота
COPY . .

# Порт для HTTP API (должен совпадать с тем, что указан в настройках BotHost)
ENV PORT=8080
EXPOSE 8080

# Запускаем бота напрямую — он сам поднимает polling + aiohttp сервер
CMD ["python", "bot.py"]
