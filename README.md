# 🏠 Homelab — Raspberry Pi 5 Self-Hosted Server

24/7 self-hosted home server running on a **Raspberry Pi 5 (8 GB)** with Raspberry Pi OS Lite. It hosts personal automation, finance dashboards, local AI models, network-wide ad blocking and a password manager — all containerized with Docker and remotely accessible in a secure way.

> ⚠️ This repository documents the architecture and configuration approach. No secrets, tokens or real credentials are stored here.

## 📐 Architecture

```
Internet ──► Cloudflare Tunnel ──┐
                                 │
Tailscale (private mesh VPN) ────┤
                                 ▼
                       ┌─────────────────────┐
                       │   Raspberry Pi 5    │
                       │  (Docker Compose)   │
                       ├─────────────────────┤
                       │ n8n        Grafana  │
                       │ PostgreSQL Ollama   │
                       │ Vaultwarden AdGuard │
                       │ Samba               │
                       └─────────────────────┘
```

## 🧩 Services

| Service | Purpose |
|---|---|
| **n8n** | Workflow automation (personal finance tracking, notifications) |
| **PostgreSQL** | Database backend for n8n and personal data |
| **Grafana** | Dashboards for finance and system monitoring |
| **Ollama (Gemma)** | Local LLM inference — private AI without sending data to the cloud |
| **Vaultwarden** | Self-hosted Bitwarden-compatible password manager |
| **AdGuard Home** | Network-wide DNS filtering and ad blocking |
| **Cloudflare Tunnel** | Secure public exposure of selected services without opening ports |
| **Tailscale** | Zero-config private mesh VPN with MagicDNS for remote access |
| **Samba** | Local file sharing |

## 🔒 Security decisions

- **No open ports on the router**: external access only via Cloudflare Tunnel and Tailscale.
- **Network segmentation at home**: trusted devices on a personal router (TP-Link Archer AX18), IoT and guests isolated on the ISP router.
- Services bound to `127.0.0.1` and exposed selectively through the VPN, not to the whole LAN.
- DNS-level filtering with AdGuard Home for every device on the network.
- Secrets managed via environment files excluded from version control.

## 🚀 Quick start

```bash
git clone https://github.com/PedroBatistaS/homelab.git
cd homelab
cp .env.example .env   # fill in your own values
docker compose up -d
```

## 🗺️ Roadmap

- [ ] Automated off-site backups
- [ ] Uptime monitoring with alerting
- [ ] Watchtower / automated image updates
- [ ] Voice assistant integration (see [grandpa-voice-assistant](https://github.com/PedroBatistaS/grandpa-voice-assistant))

## 📄 License

MIT
