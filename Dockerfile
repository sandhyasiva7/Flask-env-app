# Use official Python base image
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Copy requirements (create this next)
COPY requirements.txt .

# Install dependencies
RUN pip install --progress-bar off --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Run flask app
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
