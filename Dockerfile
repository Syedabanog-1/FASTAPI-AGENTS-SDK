# Use a specific version of Python to avoid floating tags
FROM python:3.12-slim AS base

WORKDIR /app

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Install system dependencies with security updates
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# ---- deps stage ----
FROM base AS deps

COPY pyproject.toml .

# Upgrade pip, setuptools, and wheel to latest versions for security
RUN pip install --upgrade pip setuptools wheel && \
    pip install --no-cache-dir .

# ---- runtime stage ----
FROM base AS runtime

# Create a non-root user for security
RUN groupadd -r appgroup && useradd -r -g appgroup -s /bin/false appuser

# Copy installed packages from deps stage
COPY --from=deps /usr/local /usr/local

# Copy application code
COPY . .

# Change ownership to non-root user
RUN chown -R appuser:appgroup /app
USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host=0.0.0.0", "--port=8000"]
