# 🌐 Network design

## Home network segmentation

The home network is intentionally split into two segments:

| Segment | Router | Devices |
|---|---|---|
| **Trusted** | TP-Link Archer AX18 (personal router) | Raspberry Pi 5, personal PCs, phones, laptops |
| **Untrusted** | ISP router (Movistar) | IoT devices, guests, access points |

This way, a compromised IoT device or a guest cannot reach the homelab or personal machines directly.

## Remote access strategy

**No ports are opened on the router.** External access works through two layers:

### Tailscale (private access)
- Mesh VPN installed on the **host** (not containerized).
- MagicDNS enabled — the server is reachable as `raspberry` from any enrolled device.
- All web UIs (n8n, Grafana, Vaultwarden, AdGuard) are bound to `127.0.0.1` on the host and accessed through the Tailscale interface only.
- Exit node enabled: the Pi can route all traffic from my phone/laptop when on untrusted networks, with AdGuard DNS filtering applied.

### Cloudflare Tunnel (selective public access)
- Outbound-only connection from the `cloudflared` container to Cloudflare's edge.
- Only specific services (e.g. n8n webhooks) are published, each behind its own hostname.
- TLS, DDoS protection and access policies are handled at Cloudflare's edge.

## DNS

AdGuard Home listens on port 53 for the LAN and is set as the DNS server on the router, providing network-wide ad and tracker blocking for every device, including those that cannot run a blocker themselves (TVs, IoT).

## Port map (host)

| Port | Bound to | Service |
|---|---|---|
| 53 | LAN | AdGuard DNS |
| 3000 | 127.0.0.1 | Grafana |
| 5678 | 127.0.0.1 | n8n |
| 8081 | 127.0.0.1 | AdGuard UI |
| 8222 | 127.0.0.1 | Vaultwarden |
| 11434 | 127.0.0.1 | Ollama API |
| 5432 | 127.0.0.1 | PostgreSQL |
