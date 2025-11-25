# Dockerfile
# Proof of: Containerized Workflows, Linux/Unix Systems
FROM python:3.10-slim-buster

# Install system dependencies for systems-level testing
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Set up work directory
WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy automation scripts
COPY src/ ./src/
COPY scripts/ ./scripts/

# Make shell scripts executable (Proof of Linux permissions knowledge)
RUN chmod +x scripts/*.sh

# Define entrypoint for the validation agent
ENTRYPOINT ["./scripts/entrypoint.sh"]
