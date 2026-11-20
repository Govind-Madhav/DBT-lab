# Use Python 3.11 as it is more stable for dbt and Flask dependencies
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies for MySQL and standard build tools
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file (to be created)
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Expose the Flask port
EXPOSE 5000

# Set environment variable for Flask
ENV FLASK_APP=backend/app.py

# Default command to run the backend (can be overridden)
CMD ["python", "backend/app.py"]
