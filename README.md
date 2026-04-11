# 🤖 AI Agent Stack — Cloud Edition

Full cloud setup: **Open WebUI** (chat frontend) + **Ollama** (local models) + **NVIDIA NIM** (free cloud models like Nemotron 49B) + **CrewAI** (multi-agent) + **Flowise** (visual agent builder).

---

## ☁️ Option A — GitHub Codespaces (Recommended — Free, Zero Setup)

> **One click. Everything installs automatically.**

1. Click **Code → Codespaces → New codespace** on this repo
2. Wait ~3 minutes for setup to complete (installs Ollama, Open WebUI, CrewAI)
3. Port **8080** auto-opens → your chat UI is live
4. Optional: add your NVIDIA API key to `.env` to unlock **Nemotron 49B**, **Llama 70B**, **DeepSeek R1**

**What you get automatically:**
- ✅ Ollama with `llama3.2:3b` pulled and ready
- ✅ Open WebUI at port 8080
- ✅ CrewAI + LangChain installed
- ✅ Flowise at port 3000

---

## 🐳 Option B — Any Cloud VM / VPS (Docker Compose)

Works on: **Railway, Render, DigitalOcean, Hetzner, AWS EC2, any Linux VPS**

### Requirements
- Linux server with 4+ CPU, 8GB+ RAM, 20GB+ disk
- Docker + Docker Compose installed

### Steps

```bash
# 1. Clone this repo
git clone https://github.com/Vitalvibe1/last-chance-
cd last-chance-

# 2. Copy env file and add your keys
cp .env.example .env
nano .env   # add NVIDIA_API_KEY if you want cloud models

# 3. Start everything
docker compose up -d

# 4. Visit your server IP
#    Open WebUI:  http://YOUR_IP:8080
#    Flowise:     http://YOUR_IP:3000
#    Ollama API:  http://YOUR_IP:11434
```

### Pull more models (run inside the VM)
```bash
docker exec -it ollama ollama pull qwen2.5:7b
docker exec -it ollama ollama pull phi4:14b
```

---

## 🚀 Add NVIDIA Cloud Models (FREE — No GPU Needed)

Unlock **Nemotron Super 49B**, **Llama 3.3 70B**, **DeepSeek R1** — all for free.

1. Go to [build.nvidia.com](https://build.nvidia.com) → Sign up → **Get API Key** (free)
2. Copy your `nvapi-...` key into `.env`:
   ```
   NVIDIA_API_KEY=nvapi-xxxxxxxxxxxxxxxxxxxx
   ```
3. In **Open WebUI** → ⚙️ Settings → **Connections** → Add connection:
   - **URL:** `https://integrate.api.nvidia.com/v1`
   - **API Key:** your `nvapi-` key
4. Done — Nemotron, Llama 70B, DeepSeek R1 appear in model selector

### Available free NVIDIA models
| Model | What it's for |
|---|---|
| `nvidia/llama-3.1-nemotron-ultra-253b-v1` | Most capable reasoning |
| `nvidia/llama-3.3-nemotron-super-49b-v1` | Fast + smart balance |
| `meta/llama-3.3-70b-instruct` | General purpose |
| `deepseek-ai/deepseek-r1` | Deep reasoning |
| `mistralai/mixtral-8x22b-instruct-v0.1` | Multilingual |

---

## 🤖 Multi-Agent with CrewAI

```bash
# Install
pip install crewai crewai-tools

# Run the example (researcher + writer agents)
python agents/crew_example.py
```

Edit `agents/crew_example.py` to change what the agents do or swap models.

---

## 📦 What's in This Repo

```
.devcontainer/
  devcontainer.json   ← Codespaces config (auto-installs everything)
  setup.sh            ← Post-create setup script

agents/
  crew_example.py     ← CrewAI multi-agent example

docker-compose.yml    ← Full stack for cloud VM deployment
.env.example          ← Environment variable template
README.md             ← This file
```

---

## 🌐 Local Models vs Cloud Models

| | Local (Ollama) | Cloud (NVIDIA NIM) |
|---|---|---|
| Cost | Free | Free (with limits) |
| Privacy | 100% private | Sent to NVIDIA |
| Speed | Depends on hardware | Fast (NVIDIA datacenter) |
| Size | Limited by RAM | Up to 253B parameters |
| Internet needed | No | Yes |

**Tip:** Use local models for sensitive data, cloud models for complex tasks.
