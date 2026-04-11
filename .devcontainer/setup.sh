#!/bin/bash
set -e

echo "============================================"
echo "  AI Agent Stack — Cloud Setup Starting..."
echo "============================================"

# ── 1. Install Ollama ──────────────────────────────────────────────────────────
echo ""
echo "[1/5] Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh
nohup ollama serve > /tmp/ollama.log 2>&1 &
sleep 5
echo "✅ Ollama running at http://localhost:11434"

# ── 2. Pull a default local model ─────────────────────────────────────────────
echo ""
echo "[2/5] Pulling default model (llama3.2:3b — fast & small)..."
echo "      (You can pull bigger models later: ollama pull qwen2.5:7b)"
ollama pull llama3.2:3b
echo "✅ Model ready"

# ── 3. Install Python packages ────────────────────────────────────────────────
echo ""
echo "[3/5] Installing Python packages..."
pip install --quiet --upgrade pip
pip install --quiet open-webui crewai crewai-tools langchain-community
echo "✅ Python packages installed"

# ── 4. Start Open WebUI ───────────────────────────────────────────────────────
echo ""
echo "[4/5] Starting Open WebUI on port 8080..."
nohup python -m open_webui serve --port 8080 --host 0.0.0.0 > /tmp/webui.log 2>&1 &
sleep 8
echo "✅ Open WebUI running at http://localhost:8080"

# ── 5. Write env template ─────────────────────────────────────────────────────
echo ""
echo "[5/5] Writing .env template..."
if [ ! -f .env ]; then
  cat > .env << 'EOF'
# ── NVIDIA NIM API (free tier at build.nvidia.com) ──
# Get your free key at: https://build.nvidia.com
NVIDIA_API_KEY=nvapi-xxxxxxxxxxxxxxxxxxxx

# ── Open WebUI ──
WEBUI_SECRET_KEY=changeme
WEBUI_AUTH=False

# ── Ollama ──
OLLAMA_BASE_URL=http://localhost:11434
EOF
  echo "✅ .env file created — add your NVIDIA API key to unlock cloud models"
fi

echo ""
echo "============================================"
echo "  ✅ Setup Complete!"
echo ""
echo "  📌 Open WebUI   → port 8080 (auto-opens)"
echo "  📌 Ollama API   → port 11434"
echo ""
echo "  💡 Next steps:"
echo "  1. Open port 8080 in the Ports tab"
echo "  2. Add your NVIDIA API key to .env"
echo "  3. In Open WebUI → Settings → Connections:"
echo "     URL: https://integrate.api.nvidia.com/v1"
echo "     Key: (your nvapi- key)"
echo "  4. Pull bigger models: ollama pull qwen2.5:14b"
echo "============================================"
