FROM python:3.11-slim

WORKDIR /app

COPY main.py client.py requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt || true

ENV HOST=0.0.0.0
ENV PORT=8765
ENV LOG_FILE=/app/logs/service.log

RUN mkdir -p /app/logs

EXPOSE 8765

CMD ["python", "main.py"]