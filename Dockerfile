# Use the official lightweight Python image.
FROM python:3.12-slim

# Set working directory.
WORKDIR /app

# Install build dependencies (gcc, etc.) if needed for any compiled packages.
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential && \
    rm -rf /var/lib/apt/lists/*

# Copy the requirements file and install dependencies.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code.
COPY app/ ./app

# Expose the port the app runs on.
EXPOSE 8000

# Command to run the FastAPI app with uvicorn.
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
