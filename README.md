# Ashley Denham

**Self-taught developer · AI, automation and self-hosting · Adelaide, South Australia**

I build practical AI tools and the infrastructure they run on: local LLMs, MCP integrations, home automation and a self-hosted home lab. My rule of thumb is that if something can run on my own hardware, on my own network, it should.

[ashleydenham.dev](https://ashleydenham.dev) · [LinkedIn](https://www.linkedin.com/in/ashley-denham-35a3662b) · [Hugging Face](https://huggingface.co/AshleyDenham) · [X](https://x.com/ashleydoyle) · [Reddit](https://www.reddit.com/user/ashleydenham)

## Background

| When | What |
|---|---|
| Age 12 | Started programming by building and hosting RuneScape private servers. |
| 2010 | Built a full turn-based game as my final-year IT project and won the SACE Information Technology award as the top IT student. |
| Law | Turned down scholarship offers to study a Bachelor of Laws. After working in legal practice, I found it wasn't the right fit. |
| Nursing | Moved on to a Bachelor of Nursing, writing code on the side the whole way through. |
| Now | Turning my lifelong passion into my career: developing full time, focused on AI tooling, automation and self-hosted systems. |

## Featured work

### [Hammy](https://github.com/ashleydenham/Hammy): a fine-tuned trading LLM
A momentum day-trading companion for NASDAQ and NYSE tech stocks that gives direct, structured analysis: entries, stops, targets and risk/reward.
- Base model: `Qwen/Qwen3.5-35B-A3B` (mixture-of-experts, about 3B active parameters)
- Method: QLoRA, 4-bit quantised base with bf16 adapters, LoRA rank 32 (alpha 64), 4,096-token context

### [bambu-grok](https://github.com/ashleydenham/bambu-grok): AI-driven 3D printing
Lets an AI agent drive a Bambu Lab P2S printer and design models.
- MCP servers for printer control and for Blender (22 tools), wired into both Grok Build and Claude Desktop
- A Next.js dashboard for managing prints and a model library

### Desk dashboard for a Corsair Xeneon Edge
A Python server and single-page web app on a 14.5" touchscreen strip.
- Now playing with time-synced lyrics, plus romaji and English translation under Japanese, Korean and Chinese lines
- A live stock chart, an Apple Music search that plays on the Apple TV, and smart-home controls through the Home Assistant API
- A watchdog that restarts the lyrics helper when it stalls

## Home lab

```mermaid
flowchart LR
  subgraph net["Network: TP-Link Omada SDN, 2.5 GbE"]
    nas["TrueNAS SCALE<br/>ZFS RAIDZ1, 3 × 8 TB"]
    studio["Mac Studio M4 Max, 128 GB<br/>local LLMs (LM Studio)"]
    srv["Always-on Mac server<br/>Jellyfin · Home Assistant · Scrypted"]
  end
  studio -- models and agents --> srv
  srv -- media and backups --> nas
  srv -- HomeKit --> home["Apple Home and Apple TV"]
```

- **Storage:** TrueNAS SCALE on ZFS, with snapshots, holds and read-only datasets for irreplaceable backups.
- **Networking:** Omada SDN controller with managed 2.5 GbE switching, VLANs, wildcard DNS through Cloudflare, and Tailscale for remote access.
- **Media:** Jellyfin with hardware transcoding (Apple VideoToolbox), containerised services under OrbStack, and Caddy as the reverse proxy.
- **Smart home:** Home Assistant, plus Scrypted bridging IP cameras into HomeKit Secure Video.
- **Local AI:** open-weight models served from the Mac Studio, and a personal assistant agent that sends alerts over iMessage.

## Tech I use

**Languages:** Python, TypeScript, JavaScript, Bash<br/>
**AI:** Claude and MCP, LM Studio, Hugging Face, QLoRA fine-tuning<br/>
**Infrastructure:** Docker, TrueNAS and ZFS, Caddy, Tailscale, Cloudflare Workers, Omada<br/>
**Home automation:** Home Assistant, Scrypted, HomeKit
