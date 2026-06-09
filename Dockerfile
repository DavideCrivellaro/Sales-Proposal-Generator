FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY multisafepay_app.py .
CMD gunicorn --bind 0.0.0.0:$PORT multisafepay_app:app
