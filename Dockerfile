FROM python:3.9-slim

WORKDIR /app

# copy requirements first to install dependencies
COPY requirements.txt .

# install dependencies
RUN pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# copy the rest of your app
COPY . .

EXPOSE 5000

CMD ["python", "app.py"]

