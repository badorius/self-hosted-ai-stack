# 🧠 self-hosted-ai-stack

A production-ready, local-first AI infrastructure for **Arch Linux** and **NVIDIA GPUs**. 

This repository provides an **Infrastructure as Code (IaC)** approach to deploying a private AI ecosystem using Docker, Ollama, and Open WebUI.

---

## 🚀 Overview

- **Inference Agent:** [Ollama](https://ollama.com/) running locally with NVIDIA container acceleration.
- **Client Interface:** [Open WebUI](https://github.com/open-webui/open-webui) for a ChatGPT-like experience.
- **Privacy:** 100% air-gapped from third-party AI providers. Your data never leaves your LAN.
- **Hardware Optimized:** Tailored for NVIDIA RTX 30-series (Tested on 3070 Ti).

## 🛠️ Host Setup (Arch Linux)

Before deploying, ensure your host is ready to share the GPU with Docker containers:

1. **Install Dependencies:**
   ```bash
   sudo pacman -S nvidia-utils nvidia-container-toolkit docker-compose ufw

    Configure Docker for NVIDIA:
    Bash

    # Configure the NVIDIA runtime for Docker
    sudo nvidia-ctk runtime configure --runtime=docker
    sudo systemctl restart docker

    Verify GPU Access:
    Bash

    docker run --rm --runtime=nvidia --gpus all nvidia/cuda:12.0-base-ubuntu22.04 nvidia-smi

📦 Deployment

    Clone the repository:
    Bash

    git clone [https://github.com/your-username/self-hosted-ai-stack.git](https://github.com/your-username/self-hosted-ai-stack.git)
    cd self-hosted-ai-stack

    Launch the infrastructure:
    Bash

    docker-compose up -d

    Access the Client:
    Open your browser at http://localhost:3000

🔒 Security & LAN Access

To use the AI from other devices (laptop, tablet) within the same Wi-Fi without exposing it to the internet:

    Enable Firewall Rules:
    Bash

    # Allow traffic to the Web UI (Port 3000) from your local network
    # Adjust the IP range (192.168.1.0/24) to match your LAN
    sudo ufw allow from 192.168.1.0/24 to any port 3000
    sudo ufw enable

    Remote Connection: Find your tower's local IP and point your browser or OpenClaw client to http://<TOWER-IP>:3000.

🤖 Recommended Models

Once the stack is running, pull these models via the Web UI or docker exec:

    Llama 3.1 8B: Best for balance (Fits perfectly in 8GB VRAM).

    Mistral 7B v0.3: Excellent reasoning and speed.

    DeepSeek-Coder: Specialized for development tasks.

🧠 Initial Model Setup

After the containers are up, you need to download a model. You can do this directly from the Web UI or via CLI:

Option A: Command Line (Recommended)
	Run this command to download the optimized Llama 3.1 8B model:
	```bash
	docker exec -it ai-agent ollama run llama3.1

Built with ❤️ on Arch Linux 🚀
