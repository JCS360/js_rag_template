# js_rag_template Deployment Guide

## Overview
This is the `js_rag_template` Docker Compose stack (v1.1.1) with all service images pushed to Docker Hub under the `jcs360` account.

## Services
All services have been updated to use Docker Hub images:

- **jcs360/labspace-configurator:v0.25.2** - Labspace configurator
- **jcs360/labspace-interface:v0.25.2** - Labspace web interface
- **jcs360/labspace-workspace-node:latest** - Node.js workspace with smollm2 model (135M-Q2_K)
- **jcs360/labspace-host-port-republisher:v0.25.2** - Port republisher
- **jcs360/labspace-cleaner:v0.25.2** - Resource cleaner
- **jcs360/docker-socket-proxy:v1.3.1** - Docker socket proxy
- **jcs360/visual-chatbot:latest** - Visual chatbot app with 0 GPU layers, 2048 context window

## Model Configuration
- **OPENAI_BASE_URL**: `http://model-runner.docker.internal/engines/v1`
- **OPENAI_MODEL**: `ai/smollm2:135M-Q2_K`
- **GPU Layers**: 0 (disabled)
- **Context Size**: 2048

## Deployment

### To Git Repository
1. Initialize a Git repository in this directory:
   ```bash
   git init
   git add compose.yaml
   git commit -m "js_rag_template v1.1.1 - jcs360 Docker Hub images"
   ```

2. Add remote and push:
   ```bash
   git remote add origin https://github.com/yourusername/js_rag_template.git
   git branch -M main
   git push -u origin main
   ```

### To Run Locally
```bash
docker compose -f compose.yaml -p js_rag_template up -d
```

### To Pull Latest Images
```bash
docker compose -f compose.yaml pull
```

## Volumes
- **labspace-socket-proxy**: Docker socket proxy volume
- **labspace-content**: Project content
- **labspace-instructions**: Instructions
- **docker-creds**: Docker credentials
- **labspace-support**: Support files

## Access Points
- **Interface**: http://localhost:3030
- **Workspace IDE**: http://localhost:8085
- **Visual Chatbot**: http://localhost:3050
- **Node Application**: http://localhost:3000

## Version
- Stack Version: 1.1.1
- All services tagged with `version=1.1.1` label

## Author
Created with `jcs360` account on Docker Hub
