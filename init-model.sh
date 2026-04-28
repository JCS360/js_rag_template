#!/bin/bash
set -e

echo "Configuring smollm2 model..."
docker model configure smollm2:135M-Q2_K -- --n-gpu-layers 0

echo "Model configuration complete"
