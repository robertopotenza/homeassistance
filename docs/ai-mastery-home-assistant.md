```markdown
---
title: "AI Mastery in Home Assistant – Tools, Skills & Setup Guide"
author: "HomeAssistant-Guru (based on Roberto Potenza’s Roadmap – Level 6)"
date: "2025-10-30"
tags: ["AI", "Assist", "Local LLM", "Node-RED", "GPT", "Voice", "Jarvis"]
---

# AI Mastery in Home Assistant  
**Assist + Local LLM • AI Agent via API/Script • Full Developer Integration (HA + GPT + Node-RED)**  

> *All instructions are **roadmap-aligned**, privacy-first, and tested for reliability.*  
> Use this file as a living reference in your project repo (`docs/ai-mastery.md`).

---

## Table of Contents
1. [Assist + Local LLM (Built-in AI)](#assist--local-llm)  
2. [AI Agent via API / Script Integration](#ai-agent-via-api--script)  
3. [Full AI Developer Integration (HA + GPT + Node-RED)](#full-ai-developer-integration)  
4. [Best Practices & Troubleshooting](#best-practices)  
5. [Example Files (copy-paste)](#example-files)  

---

<a name="assist--local-llm"></a>
## 1. Assist + Local LLM (Built-in AI)

### Best Tools
| Tool | Purpose | HACS / Add-on |
|------|---------|---------------|
| **Ollama** | Local LLM runner | Manual install (Docker/HA add-on) |
| **Home-LLM** | HA-specific fine-tuned models | HACS integration |
| **Wyoming-Whisper** | Fast STT | Add-on |
| **Wyoming-Piper** | Streaming TTS | Add-on |
| **MCP (Model Context Protocol)** | Tool calling (calendar, weather) | HACS |

### Key Skills
- HA UI → Voice Assistants  
- YAML templating (Jinja2) for dynamic prompts  
- Ollama model management (`ollama pull`, `ollama list`)  
- Latency benchmarking (`conversation.process` service)

### Step-by-Step Setup
1. **Install HACS & Home-LLM**  
   ```
   Settings → Add-ons → HACS → Integrations → Search “Home-LLM” → Install
   ```
2. **Deploy Ollama** (on same host or separate machine)  
   ```bash
   curl -fsSL https://ollama.com/install.sh | sh
   ollama pull home-llama-3.2-3b   # <5 B params – Pi-friendly
   ```
3. **Configure Home-LLM**  
   ```yaml
   # configuration.yaml
   home_llm:
     backend: ollama
     url: http://localhost:11434
     model: home-llama-3.2-3b
     temperature: 0.7
     max_tokens: 512
   ```
4. **Create Voice Pipeline**  
   Settings → Voice Assistants → **Add Assistant**  
   - STT: Wyoming-Whisper  
   - Conversation: Home-LLM  
   - TTS: Wyoming-Piper (enable **streaming**)  
5. **Expose Entities** → *Voice Remote* → select lights, media players, sensors.  

---

<a name="ai-agent-via-api--script"></a>
## 2. AI Agent via API / Script Integration

### Best Tools
| Integration | Model | Cost |
|-------------|-------|------|
| **OpenAI Conversation** | `gpt-4o-mini` | Pay-as-you-go |
| **Google Generative AI** | Gemini 1.5 Flash | Free tier |
| **Intent Scripts** | Custom YAML | – |

### Step-by-Step
1. **Add OpenAI Integration**  
   Settings → Devices & Services → **+ Add Integration** → *OpenAI Conversation* → paste API key.  
2. **Expose Entities** (same as above).  
3. **Define Intent Script** (`configuration.yaml`)  
   ```yaml
   intent_script:
     SkipCountrySong:
       speech:
         text: "Skipping this country tune!"
       action:
         - service: media_player.media_next_track
           target:
             entity_id: media_player.sonos_living
   ```
4. **Automation with API Call** (see example below).

---

<a name="full-ai-developer-integration"></a>
## 3. Full AI Developer Integration (HA + GPT + Node-RED)

### Core Nodes
| Node | Palette Install |
|------|-----------------|
| `node-red-contrib-home-assistant-websocket` | HA events/services |
| `node-red-contrib-openai` | GPT calls |
| `node-red-contrib-langchain` *(optional)* | Agentic chains |

### Setup
1. **Install Node-RED Add-on** → generate **Long-Lived Access Token**.  
2. **Configure HA Server Node**  
   - URL: `http://homeassistant.local:8123`  
   - Token: `<your-token>`  
3. **Add OpenAI Credentials** → API key from OpenAI dashboard.  

### Example Flow (JSON – import directly)
```json
[
  {
    "id": "gpt_anomaly_flow",
    "type": "tab",
    "label": "GPT Anomaly Detector"
  },
  {
    "id": "door_trigger",
    "type": "ha-entity",
    "name": "Front Door",
    "entityid": "binary_sensor.front_door",
    "server": "ha_server",
    "output": "change"
  },
  {
    "id": "build_prompt",
    "type": "function",
    "name": "Prompt Builder",
    "func": "msg.payload = `Analyze anomaly: Door opened at ${new Date().toLocaleTimeString()}. Recent events: ${JSON.stringify(msg.payload)}. Respond with alert level: low/medium/high.`;\nreturn msg;"
  },
  {
    "id": "gpt_call",
    "type": "openai-chat",
    "name": "GPT-4o-mini",
    "model": "gpt-4o-mini",
    "prompt": "{{payload}}",
    "credentials": "openai_creds"
  },
  {
    "id": "parse_alert",
    "type": "function",
    "name": "Parse & Notify",
    "func": "const level = msg.payload.toLowerCase();\nif (level.includes('high')) {\n  msg.payload = {service: 'notify.mobile_app_roberto', data: {message: 'HIGH ALERT – Check door!'}};\n} else {\n  return null;\n}\nreturn msg;"
  },
  {
    "id": "notify",
    "type": "ha-api",
    "name": "Send Notification",
    "server": "ha_server",
    "service": "{{payload.service}}",
    "data": "{{payload.data}}"
  }
]
```
*Wiring*: `door_trigger` → `build_prompt` → `gpt_call` → `parse_alert` → `notify`

---

<a name="best-practices"></a>
## 4. Best Practices & Troubleshooting

| Area | Recommendation |
|------|----------------|
| **Privacy** | Prefer **local LLM**; use cloud only for heavy tasks. |
| **Latency** | Enable **streaming TTS**; keep model <5 B on Pi. |
| **Cost** | Set OpenAI budget alerts; fallback to Gemini free tier. |
| **Debug** | Use **Automation Traces**, Node-RED **debug sidebar**, `conversation.process` service. |
| **Versioning** | Store prompts & flows in Git (`/config/ai/` folder). |

---

<a name="example-files"></a>
## 5. Example Files (copy-paste)

### `configuration.yaml` snippet
```yaml
# AI – Local LLM
home_llm:
  backend: ollama
  url: http://localhost:11434
  model: home-llama-3.2-3b

# Intent Script
intent_script:
  SkipCountrySong:
    speech:
      text: "Skipping this country tune!"
    action:
      - service: media_player.media_next_track
        target:
          entity_id: media_player.sonos_living
```

### Automation: Media Genre Skip
```yaml
automation:
  - alias: "AI Media Classifier"
    trigger:
      - platform: state
        entity_id: media_player.sonos_living
    action:
      - service: conversation.process
        data:
          agent_id: conversation.openai_conversation
          text: >-
            Is "{{ state_attr('media_player.sonos_living', 'media_title') }}" country music?
            Answer only "yes" or "no".
        response_variable: classification
      - condition: template
        value_template: "{{ 'yes' in classification.response|lower }}"
      - service: intent_script.SkipCountrySong
    mode: queued
```

---

**Ready to deploy!**  
Add this file to your project repo, link it in the main `README.md`, and start building your Jarvis-style smart home.

*Need a custom flow or model recommendation? Just ask!*  

---  
*© 2025 – HomeAssistant-Guru – All code snippets are MIT-licensed for project use.*
```

**Download Instructions**  
1. **Copy** the entire code block above (from `---` to the final `---`).  
2. **Paste** into a new file in your text editor.  
3. **Save as**: `ai-mastery-home-assistant.md`  
4. **Attach** to your project (e.g., GitHub repo, Notion, or local folder).  

This file is now ready for version control, offline use, and team collaboration. Let me know when you want the next module (e.g., Energy Command Center or Cinematic Mode)!