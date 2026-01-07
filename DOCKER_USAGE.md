# Docker Usage Guide

This guide explains how to build and run the FastAPI Agents SDK using Docker, based on the hands-on-command-journey.md guidelines.

## Building the Docker Image

```bash
docker build -t fastapi-agents-sdk:latest .
```

Note: The build process may take 30-60 minutes due to large dependencies (TensorFlow ~620MB).

## Running the Container

### Production Mode

```bash
docker run --rm -p 8000:8000 -e GEMINI_API_KEY=AIzaSyCb1y-FTkRybydbR3ZE3iqqMDUkBOG84nE fastapi-agents-sdk:latest
```

### With Environment File

```bash
docker run --rm -p 8000:8000 --env-file .env fastapi-agents-sdk:latest
```

### Development Mode (with hot reload and bind mount)

```bash
# Windows
docker run --rm -it -p 8000:8000 -v "%cd%":/app -w /app -e GEMINI_API_KEY=your_key_here python:3.12-slim bash -lc "pip install -e . && uvicorn main:app --host 0.0.0.0 --port 8000 --reload"

# Linux/Mac
docker run --rm -it -p 8000:8000 -v "$(pwd)":/app -w /app -e GEMINI_API_KEY=your_key_here python:3.12-slim bash -lc "pip install -e . && uvicorn main:app --host 0.0.0.0 --port 8000 --reload"
```

## Testing the API

Once running, test the endpoints:

```bash
# Health check
curl http://localhost:8000/

# Chat endpoint
curl -X POST http://localhost:8000/chat/ \
  -H "Content-Type: application/json" \
  -d '{"prompt": "Tell me about AI agents"}'
```

## Docker Commands Reference

### View running containers
```bash
docker ps
```

### View all containers
```bash
docker ps -a
```

### View logs
```bash
docker logs -f <container_name>
```

### Stop container
```bash
docker stop <container_name>
```

### Remove container
```bash
docker rm <container_name>
```

### View images
```bash
docker images
```

### Remove image
```bash
docker rmi fastapi-agents-sdk:latest
```

### Cleanup unused resources
```bash
docker system prune
docker system prune -a --volumes  # More aggressive cleanup
```

## Image Details

- Base: `python:3.12-slim`
- Multi-stage build for smaller final image
- Port: 8000
- Dependencies installed via pyproject.toml

## Environment Variables

- `GEMINI_API_KEY` (required): AIzaSyCb1y-FTkRybydbR3ZE3iqqMDUkBOG84nE
- `PYTHONDONTWRITEBYTECODE=1`: Prevent Python from writing .pyc files
- `PYTHONUNBUFFERED=1`: Force Python output to be unbuffered
