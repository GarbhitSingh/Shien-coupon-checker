# Use Python 3.10 slim image for a balance of size and compatibility
FROM python:3.10-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DEBIAN_FRONTEND=noninteractive

# Set working directory
WORKDIR /app

# Install system dependencies required for Chrome and Selenium
# 1. wget, gnupg, unzip, curl: tools for downloading/installing
# 2. Add Google Chrome's signing key and repository
# 3. Install Google Chrome Stable
RUN apt-get update && apt-get install -y \
    wget \
    gnupg \
    unzip \
    curl \
    --no-install-recommends \
    && wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add - \
    && sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list' \
    && apt-get update \
    && apt-get install -y google-chrome-stable \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
# We install exactly what is imported in your script
RUN pip install --no-cache-dir \
    aiogram \
    aiohttp \
    selenium \
    requests

# Copy the python script into the container
COPY Shein_genrate.py .

# Run the bot
CMD ["python", "Shein_genrate.py"]
