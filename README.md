# Home Assistant AI Mastery Project – Complete File References

**Project**: `ha-ai-mastery`  
**Author**: Roberto Potenza (via **HomeAssistant-Guru**)  
**Level**: 6 – Advanced / AI / Integration  
**Date**: 2025-10-31  
**Timezone**: America/Denver

---

## 🚀 Quick Start

**New to this repository?** Start here:

1. **Read** [`setup-guide.md`](setup-guide.md) - Complete setup instructions
2. **Browse** [`docs/Home_Assistant_Mastery_Roadmap.md`](docs/Home_Assistant_Mastery_Roadmap.md) - Learning path
3. **Explore** [`config/`](config/) - Ready-to-use configuration files
4. **Test** [`scripts/`](scripts/) - Helper tools for testing

**Visual Guide**: See [`REPOSITORY_MAP.md`](REPOSITORY_MAP.md) for a complete navigation guide.

**Already have Home Assistant?**
```bash
# Copy configs to your HA instance
cp -r config/* /path/to/your/homeassistant/config/

# Update IP addresses and entity IDs
# Then reload YAML from Developer Tools
```

---

## Home Assistant × Ollama Integration Setup (by Roberto Potenza)

**Objective**  
Enable **secure, LAN-based integration** between **Home Assistant** and **Ollama** running on **Windows 10/11**, allowing **local AI inference** through automations, dashboards, or voice assistants.

---

### System Summary
| Component | Details |
|---------|--------|
| **PC Host** | Windows 10/11 (`192.168.4.23`) |
| **Home Assistant Host** | `192.168.4.139` |
| **Ollama Version** | `0.12.7` |
| **Network Binding** | `0.0.0.0:11434` (IPv4 + IPv6 `[::]:11434`) |
| **Firewall Rule** | Inbound TCP `11434` allowed |

---

## Step-by-Step Setup

### 1. Install Ollama (Windows)
Download from:  
[https://ollama.com/download](https://ollama.com/download)

Verify:
```powershell
ollama --version
```
**Output**:
```
ollama version is 0.12.7
```

---

### 2. Add Ollama to System PATH
1. Open **System Properties → Advanced → Environment Variables**  
2. Under **User variables → Path → Edit**  
3. Add:
   ```
   C:\Users\RobertoPotenza\AppData\Local\Programs\Ollama
   ```
4. Open **new PowerShell window** → retest:
   ```powershell
   ollama --version
   ```

---

### 3. Set Ollama to Listen on LAN
By default, Ollama binds only to `localhost`. To expose to LAN:

```powershell
setx OLLAMA_HOST "0.0.0.0:11434"
```

**Kill existing processes**:
```powershell
Stop-Process -Name "ollama" -Force
```

**Restart Ollama**:
```powershell
ollama serve
```

**Verify binding**:
```powershell
netstat -ano | findstr 11434
```
**Expected**:
```
TCP    0.0.0.0:11434        0.0.0.0:0              LISTENING
```

---

### 4. Allow Windows Firewall Access
```powershell
netsh advfirewall firewall add rule name="Ollama API" dir=in action=allow protocol=TCP localport=11434
```

---

### 5. Verify Connectivity from Home Assistant
In HA terminal:
```bash
curl http://192.168.4.23:11434/api/tags
```
**Expected JSON**:
```json
{"models":[{"name":"llama3"}]}
```

---

### 6. Home Assistant Integration Setup
1. **Settings → Devices & Services → + Add Integration**  
2. Search: `Ollama`  
3. Enter API URL:
   ```
   http://192.168.4.23:11434
   ```
4. Submit → Models (e.g., `llama3`) now available

---

## Auto-Start Ollama at Login

### Create Auto-Start Script
**File**: `C:\Users\RobertoPotenza\Documents\StartOllama.ps1`

```powershell
# -----------------------------------------------
# Auto-start Ollama for network access
# Author: Roberto Potenza
# -----------------------------------------------

# 1. Bind Ollama to LAN
$env:OLLAMA_HOST = "0.0.0.0:11434"

# 2. Open firewall (ignore if already exists)
Try {
    netsh advfirewall firewall add rule name="Ollama API" dir=in action=allow protocol=TCP localport=11434 | Out-Null
} Catch {}

# 3. Start Ollama service quietly
Start-Process -NoNewWindow -FilePath "C:\Users\RobertoPotenza\AppData\Local\Programs\Ollama\ollama.exe" -ArgumentList "serve"

# 4. Log confirmation
Write-Output "Ollama started and listening on 0.0.0.0:11434"
```

### Add to Windows Startup
1. Open Startup folder:
   ```powershell
   shell:startup
   ```
2. Create **Shortcut** with target:
   ```
   powershell.exe -ExecutionPolicy Bypass -File "C:\Users\RobertoPotenza\Documents\StartOllama.ps1"
   ```

---

## Verification Checklist

| Check | Command | Expected Result |
|------|--------|------------------|
| Ollama version | `ollama --version` | `ollama version is 0.12.7` |
| Bound to all interfaces | `netstat -ano findstr 11434` | `0.0.0.0:11434 LISTENING` |
| Accessible from LAN | `curl http://192.168.4.23:11434/api/tags` | JSON response |
| Integration added | HA → Devices & Services | Ollama URL connected |

---

## Optional: Dashboard Chat Card (via `rest_command`)

**File**: `config/rest_command.yaml` (include in `configuration.yaml`)
```yaml
rest_command:
  ollama_prompt:
    url: "http://192.168.4.23:11434/api/generate"
    method: POST
    headers:
      Content-Type: application/json
    payload: '{"model": "llama3", "prompt": "{{ prompt }}", "stream": false}'
```

**Dashboard Example** (Markdown Card):
```yaml
type: markdown
content: |
  ### Local AI Chat
  **Prompt**: <ha-textfield id="prompt"></ha-textfield>
  <ha-button @click="send">Send</ha-button>
  <script>
    document.querySelector('ha-button').addEventListener('click', () => {
      const prompt = document.querySelector('ha-textfield').value;
      callService('rest_command.ollama_prompt', { prompt });
    });
  </script>
```

---

## Summary
**Roberto’s Ollama integration is now fully operational**:

- LAN access enabled (`0.0.0.0:11434`)  
- Firewall open  
- Auto-start configured  
- Home Assistant integration ready  

> **You can now build AI-powered automations and dashboards using your local Ollama models directly inside Home Assistant!**

---

## 📂 Repository Structure (Organized for AI Agents)

The repository is now **fully organized** for easy navigation, AI agent coding, and reading:

```
homeassistance/
│
├── config/                                      # HA configuration directory
│   ├── automations/                            # Automation YAML files
│   │   ├── ai_media_classifier.yaml           # AI song genre skip automation
│   │   └── README.md                          # Automation documentation
│   ├── dashboards/                             # Lovelace UI configs
│   │   ├── ai_voice_dashboard.yaml            # Mushroom + Bubble voice control
│   │   ├── sonos_ai_control.yaml              # Sonos + Spotcast + TTS panel
│   │   └── README.md                          # Dashboard installation guide
│   ├── configuration.yaml                      # Main AI + Intent config
│   ├── intent_scripts.yaml                     # Custom intent actions
│   ├── rest_command.yaml                       # REST API commands (Ollama)
│   └── README.md                               # Config directory guide
│
├── docs/                                        # Documentation
│   ├── ai-mastery-home-assistant.md            # Full AI guide (Level 6)
│   ├── Home_Assistant_Mastery_Roadmap.md       # Complete 7-level roadmap
│   └── Home_Assistant_Mastery_Resources.md     # Direct resource URLs
│
├── node-red/                                    # Node-RED flows
│   └── flows/
│       ├── gpt_anomaly_flow.json               # GPT-powered door anomaly detector
│       └── README.md                           # Flow installation guide
│
├── scripts/                                     # Helper scripts
│   ├── ollama_manager.sh                       # Manage Ollama models
│   ├── test_voice_pipeline.py                  # Test voice commands
│   └── README.md                               # Scripts documentation
│
├── windows/                                     # Windows-specific files
│   ├── StartOllama.ps1                         # Auto-start Ollama script
│   └── README.md                               # Windows setup guide
│
├── www/                                         # Custom web resources
│   └── README.md                               # WWW directory guide
│
├── .gitignore                                   # Git ignore rules
├── README.md                                    # This file (main documentation)
└── setup-guide.md                               # Step-by-step setup instructions
```

### 🎯 Key Features of This Structure

✅ **AI-Friendly Organization** - Clear hierarchy for AI agents to navigate  
✅ **README in Every Directory** - Self-documenting structure  
✅ **Logical Grouping** - Config, docs, scripts, flows all separated  
✅ **Easy to Extend** - Add new files in appropriate directories  
✅ **Production-Ready** - Includes .gitignore and best practices

---

## Developer Tools: YAML Reload & Validation

> **UI Path**: `Settings → System → Developer Tools → YAML`

### Check and Restart
- **Check Configuration** → Validates YAML syntax before restart  
- **Restart** → Full system reload (use only if needed)

### YAML Configuration Reloading (No Restart!)
After editing any file in `/config/`, reload **only** the modified part:

| Reload Option | When to Use |
|---------------|-------------|
| **All YAML configuration** | Full config change |
| **Location & customizations** | `customize.yaml`, `configuration.yaml` changes |
| **Automations** | After editing `automations/ai_media_classifier.yaml` |
| **Conversation** | After updating `home_llm:` or `openai_conversation:` |
| **Groups, group entities, and notify services** | Notify platform changes |
| **Input booleans / buttons / selects / etc.** | Helper updates |
| **People** | User profile changes |

**Pro Tip**:  
Use **Conversation** reload after modifying `home_llm:` or `intent_script:` → **no restart needed!**

---

## Quick Start (5 Minutes)

### 1. Prerequisites
- Home Assistant **2025.10+**
- HACS installed
- Node-RED add-on
- Ollama running (`ollama serve`) on `192.168.4.23:11434`

### 2. Install Integrations
```bash
# Via HACS
Home-LLM
MCP (Model Context Protocol)
Wyoming-Whisper (add-on)
Wyoming-Piper (add-on)
Ollama (via integration)
```

### 3. Add Local LLM Config
**File**: `config/configuration.yaml`
```yaml
home_llm:
  backend: ollama
  url: http://192.168.4.23:11434
  model: llama3
  temperature: 0.7
  max_tokens: 512
```

---

## Test Your Setup
1. **Say**: _“What’s the weather?”_ → Should use MCP + weather entity  
2. **Trigger door sensor** → Node-RED → GPT → Notification if “high” alert  
3. **Play country song** → Auto-skip via AI classifier  
4. **Dashboard chat** → Send prompt → local `llama3` response

---

## Next Steps (Roadmap Progression)
| Level | Project |
|-------|--------|
| 6 → 7 | Add **Energy Command Center** (PowerCalc + AI tariff) |
| 6 → 6 | Build **Cinematic Mode** (WLED + Sonos + TV) |
| 6 → 7 | Add **GitHub Actions** for config linting |

---

## Need Help?
Ask **HomeAssistant-Guru**:
> “Debug my Ollama connection”  
> “Optimize llama3 for faster inference”  
> “Build local AI presence detection”

---

**Ready to deploy!**  
Star this repo, fork it, and tag `@robertopotenza` when your **local Jarvis** responds in under 2 seconds.

---

## 📖 Additional Documentation

- **[Setup Guide](setup-guide.md)** - Complete installation instructions
- **[Repository Map](REPOSITORY_MAP.md)** - Visual structure and navigation guide
- **[AI Agent Guide](AI_AGENT_GUIDE.md)** - For AI agents navigating this repository
- **[Contributing](CONTRIBUTING.md)** - How to contribute to this project
- **[License](LICENSE)** - MIT License details

---

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting pull requests.

**Areas where contributions are especially welcome:**
- Additional automation examples
- Dashboard designs
- Integration guides
- Bug fixes and improvements
- Documentation updates

---

## 📝 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

*All code is MIT-licensed. Use, modify, share freely.*

---

## 🙏 Acknowledgments

- Home Assistant community for amazing integrations
- HACS developers for custom components
- Ollama team for local LLM capabilities
- All contributors to this project

---

**Download**: Clone or zip this repo → `ha-ai-mastery.zip`  
**Attach**: To Notion, Obsidian, or local `config/` folder.

*Want the Energy or Cinematic module next? Just say the word!*
