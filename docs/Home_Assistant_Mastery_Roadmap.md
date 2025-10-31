# Home Assistant Mastery Roadmap — Complete Edition

*(Roberto Potenza — Smart Automation Framework)*

---

## 🧠 Level 1 — Foundations
**Goal:** Understand the ecosystem, install, navigate, and control basic devices.

### Core Skills
- Install and access **Home Assistant OS / Yellow** on your network
- Understand **Entities**, **Devices**, and **Areas**
- Use **Lovelace Dashboards** — create, edit, duplicate, and organize views
- Configure basic **Integrations** (Sonos, Philips Hue, Tuya, Weather)
- Create your first **Automation** — *Turn on light at sunset*
- Create your first **Scene** — *Good Night* (turn off all lights, lock door)
- Understand **Triggers, Conditions, and Actions**
- Learn to **restore from a Snapshot / Backup**

### Complementary Skills
- Learn Home Assistant UI and navigation
- Understand YAML structure and indentation rules
- Identify device entity IDs and customize friendly names
- Explore **Lovelace Editor vs YAML mode**
- Test automation logic using **Developer Tools → Traces**

---

## 🧩 Level 2 — HACS (Home Assistant Community Store)
**Goal:** Extend HA with community-powered integrations and dashboards.

### Core Skills
- Install and configure **HACS**
- Add first custom repository
- Master **Custom Cards**: *Mushroom*, *Bubble Card*, *Mini Graph Card*
- Try **Adaptive Lighting** integration
- Add **Local Tuya** for cloud-free device control
- Add **PowerCalc** to estimate energy usage
- Experiment with **Alarmo** (security logic)
- Apply or create **Themes**

### Complementary Skills
- Understand **HACS update and dependency management**
- Add **Dynamic Energy Cost**, **Battery Notes**, **Layer Manager**, **WebRTC Camera**, and **BLE Monitor**
- Customize **Mushroom Dashboards** (icons, colors, tap actions)
- Combine **Bubble Card** for touch-friendly design
- Create backups before HACS updates

---

## 🤖 Level 3 — Automations & Logic
**Goal:** Build complex, intelligent, and context-aware behavior.

### Core Skills
- Learn **YAML automation syntax**
- Create automations with **Templates (Jinja2)**
- Use **Blueprints** for reusable logic
- Install **Node-RED** and build multi-trigger flows
- Use **input booleans** and **helpers** to store states
- Test triggers (motion, time, temperature)

### Complementary Skills
- Integrate **Layer Manager**, **Adaptive Lighting**, and **Weather** data
- Add **Watchdog automations** for resilience
- Debug using **Automation Traces & Logs**

---

## 🖥️ Level 4 — Dashboard Design
**Goal:** Build beautiful, responsive, and functional dashboards.

### Core Skills
- Install **Mushroom**, **Bubble**, and **Sonos Cards** via HACS
- Use **Grid**, **Horizontal Stack**, and **Conditional Cards**
- Create mobile-friendly dashboards
- Apply **Light/Dark Themes**
- Add **Mini Graphs** for temperature or energy data
- Design *Movie Mode* or *Morning Routine* views

### Complementary Skills
- Combine **Mushroom + Bubble** for modern UI
- Integrate **Sonos Card + Spotcast** for live media control
- Add **Picture Elements** for floor plan views
- Apply **decluttering-card** and **stack-in-card**
- Use conditional visibility for tablet/phone dashboards

---

## 🔌 Level 5 — Hardware & Integrations
**Goal:** Master physical devices, protocols, and network architecture.

### Core Skills
- Learn **Zigbee basics** (mesh, coordinator, routers)
- Install **ZHA** or **Zigbee2MQTT**
- Learn **Z-Wave / Matter / Thread** concepts
- Install **MQTT Broker (Mosquitto)**
- Flash and connect **ESPHome sensor or relay**
- Test **Sonoff LAN** for local control
- Pair smart plug for power monitoring
- Integrate Smart TV / Media Player

### Complementary Skills
- Optimize Zigbee channels & coverage
- Use **Local Tuya**, **WebRTC Camera**, and **Alarmo**
- Structure device naming (e.g., `switch.garage_main`)
- Test BLE and PoE networks for industrial-scale coverage

---

## 🧠 Level 6 — Advanced / AI / Integration
**Goal:** Add intelligence, contextual data, and voice interaction.

### Core Skills
- Install **OpenAI / LLM integrations** for AI logic
- Set up **Assist** for native voice control
- Add **Text-to-Speech (Google, Piper, ElevenLabs)**
- Integrate **Spotify + SpotCast** for multi-room audio
- Add **Frigate** for AI camera detection
- Create **presence detection** via GPS/Wi-Fi/Face Recognition
- Build **Energy Command Center** using PowerCalc
- Automate **dynamic cost response**
- Build **Jarvis Mode**: talk → AI → action

### Complementary Skills
- Integrate **Node-RED + GPT logic**
- Combine **Sonos + Spotcast + TTS** for feedback
- Use **Compreface / DeepStack** for recognition
- Combine **Adaptive Lighting + Dynamic Energy Cost**
- Employ **Layer Manager** for override modes

---

## 🌐 Level 7 — Reliability, Security & Optimization
**Goal:** Run a professional-grade, self-healing system.

### Core Skills
- Automate **backups** (Google Drive / Samba)
- Use **SSH & CLI** for troubleshooting
- Monitor **CPU, memory, and DB** usage
- Limit sensors/entities to avoid overload
- Use **Watchdog automations** for recovery
- Secure with **SSL (Let’s Encrypt)** + **auth tokens**
- Modularize YAML configs
- Version configs in **GitHub**
- Document system in **personal wiki**

### Complementary Skills
- Validate configs after updates
- Use **Git pre-commit linting**
- Monitor logs with **Grafana / InfluxDB**
- Add **Battery Notes** or **Maintenance Alerts**
- Apply **Adaptive restart routines**

---

## 🎧 Sonos Integration — Full Guide

Excellent question, Roberto — integrating **Sonos** into **Home Assistant** is one of the most rewarding (and “wow-factor”) parts of building an intelligent smart home or office.

### 🥇 Best & Easiest Method — Official Sonos Integration
**Recommended for 95% of users**  
Discovers Sonos automatically, adds TTS, group control, and media playback entities.

### ⚙️ Add-on for Deeper Control — SpotCast
Integrate Spotify playlists directly into Sonos automations. Example:
```yaml
service: spotcast.start
data:
  entity_id: media_player.sonos_living_room
  uri: spotify:playlist:37i9dQZF1DXcBWIGoYBM5M
```

### 🖥️ Dashboard Cards
Use **Sonos Card** (for grouping and album art) or **Mini Media Player** (for compact control).

### 🧠 Text-to-Speech (TTS)
```yaml
service: tts.google_translate_say
data:
  entity_id: media_player.sonos_kitchen
  message: "Good morning, Roberto. The temperature outside is 45 degrees."
```

### 🧩 Combine with Other Integrations
| Integration | Result |
|--------------|--------|
| Adaptive Lighting + Sonos | Lights fade with wake-up playlist |
| Alarmo + Sonos | Voice alert when alarm triggers |
| Presence + SpotCast | Welcome playlist when phone connects |
| Assist | “Hey Home Assistant, play jazz in the kitchen.” |

### 🛠️ Recommended Stack (Roberto Edition)
| Type | Integration | Purpose |
|------|--------------|----------|
| Base | Sonos Integration | Media control |
| Add-on | SpotCast | Spotify automation |
| Cards | Sonos Card + Mini Media Player | Beautiful dashboard |
| TTS | Google / Piper | Spoken alerts |
| Engine | Node-RED | Light + audio sync |
| Voice | Assist | Voice-triggered commands |

---

## 🏁 Optional Projects to Prove Mastery
- 🎮 *Cinematic Movie Mode* — Lights + TV + Sonos + WLED sync
- 🌄 *Good Morning Routine* — Weather, blinds, music, lighting
- ⚡ *Energy Command Center* — PowerCalc + tariff automation
- 🧠 *Voice Jarvis* — AI + Spotcast + TTS
- 🏠 *Multi-Room Dashboards* — Mushroom + Bubble + Sonos per room
- 🏭 *Facility Dashboard* — Layer Manager + BLE + WebRTC

---

## 🧩 Meta Skills for Continuous Growth
| Category | Core Competency |
|-----------|----------------|
| Programming | YAML, Python, Jinja2, REST/JSON |
| Networking | Zigbee, MQTT, IP, Wi-Fi, Matter |
| UI/UX Design | Mushroom, Bubble, Conditional Cards |
| Automation Logic | Blueprints, Node-RED, Templates |
| Data & Energy | PowerCalc, Dynamic Energy Cost |
| AI & Voice | OpenAI, Assist, TTS, Spotcast |
| Security | SSL, Tokens, Watchdogs |
| Maintenance | GitHub, backups, logs |
| Creativity | Routine and dashboard design |
| Community | Forum engagement, documentation sharing |
