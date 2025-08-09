FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install curl and clean up to keep image small
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Copy application files
COPY app.py /app

# Install Flask
RUN pip install flask

# Expose the container port
EXPOSE 8080

# Run the app
CMD ["python", "app.py"]
