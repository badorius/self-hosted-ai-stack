#!/bin/bash
echo "📥 Pulling Llama 3.1 8B model..."
docker exec -it ai-agent ollama pull llama3.1
echo "✅ Model ready!"
