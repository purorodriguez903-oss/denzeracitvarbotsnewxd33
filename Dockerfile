FROM python:3.11-slim

# Instalar FFmpeg y librerías de audio necesarias para Discord Voice
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    libopus0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Instalar dependencias de Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código del proyecto
COPY . .

# Puerto HTTP para Railway / Control App iOS
EXPOSE 8080

# Comando de inicio del bot
CMD ["python", "bot.py"]
