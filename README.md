# PocketNode

**Turn old smartphones into dedicated home-server status monitors or local security sensors.**

PocketNode is a lightweight, zero-cloud, open-source utility (Python standard library backend + mobile PWA frontend) that gives spare iPhones and Android phones a second life—no app store, no root, and no mandatory pip dependencies.

## Features

### 1. Status Monitor Mode (`/monitor`)
- **Live Server Telemetry (SSE)**: CPU usage, memory, disk, network RX/TX throughput, load average, uptime, and temperature (where supported).
- **Real-time Sparklines**: Smooth canvas history graphs for CPU and network I/O.
- **Service Health Grid**: Built-in HTTP(S) and TCP port checks for homelab services (Pi-hole, Home Assistant, Jellyfin, SSH, Router, etc.) with latency display.
- **OLED Burn-in Protection**: True-black theme, automatic pixel shift, display dim toggle, fullscreen kiosk, and Wake Lock API support.

### 2. Local Security Sensor Mode (`/sensor`)
- **On-Device Motion Detection**: Lightweight grayscale frame differencing in the browser—no video leaves your LAN unless an alert triggers with snapshots enabled.
- **On-Device Sound Detection**: Web Audio API RMS level meter with adjustable threshold and cooldown.
- **Battery & Power-Loss Alerts**: Uses the Battery Status API (where supported) to flag unplugged chargers or low battery.
- **Webhooks**: Optional HMAC-SHA256–signed JSON webhooks for Home Assistant, ntfy, Gotify, Discord, or custom automation endpoints.

### 3. Events & Sensors Hub (`/events`)
- View recent alerts with filter pills and clickable JPEG snapshot previews.
- Track connected sensor phones, last-seen timestamps, and battery levels.
- Optional bearer/query token authentication (`--token` or `POCKETNODE_AUTH_TOKEN`).

## Quick Start

### Zero-Install Run (Python 3.9+)
```bash
git clone https://github.com/example/pocketnode.git
cd pocketnode
python -m pocketnode serve --config config.example.json
```

Open the printed LAN URL (e.g., `http://192.168.1.50:8765/`) on your old smartphone's browser, choose **Status Monitor** or **Security Sensor**, and optionally tap **Add to Home Screen**.

### Install as a CLI
```bash
pip install .
# Optional: richer cross-platform metrics via psutil
pip install ".[metrics]"

pocketnode serve --port 8765 --token my-secret-pin
pocketnode metrics   # one-shot JSON system snapshot
```

### Docker Compose
```bash
docker compose up -d --build
```

## Camera & Microphone Note on Mobile Browsers

Most mobile browsers restrict `getUserMedia` (camera & microphone) to **HTTPS** or `localhost`. For **Security Sensor Mode** over a LAN IP:
- Serve PocketNode behind a local reverse proxy with HTTPS (Caddy, nginx, Tailscale, or mkcert), **or**
- On Android Chrome, add your LAN URL to `chrome://flags/#unsafely-treat-insecure-origin-as-secure`.

Status Monitor Mode (`/monitor`) and Events (`/events`) work directly over plain HTTP on your LAN.

## API Overview

| Endpoint | Method | Description |
| --- | --- | --- |
| `/api/health` | `GET` | Liveness check & auth requirement flag |
| `/api/config` | `GET` | Public server configuration summary |
| `/api/metrics` | `GET` | Latest system metrics snapshot |
| `/api/services` | `GET` | Latest HTTP/TCP service check results |
| `/api/stream` | `GET` | Server-Sent Events stream (`metrics`, `services`, `sensors`, `sensor_event`) |
| `/api/events` | `GET` / `POST` / `DELETE` | List, record (with optional base64 snapshot), or clear sensor events |
| `/api/sensors` | `GET` | List connected/recent sensor phones |
| `/api/sensors/heartbeat` | `POST` | Sensor phone battery & status heartbeat |
| `/api/snapshots/<file>` | `GET` | Serve saved JPEG/PNG/WebP event snapshot |

## Running Tests

```bash
python -m unittest discover -s tests -v
```

## License

[MIT](LICENSE)
