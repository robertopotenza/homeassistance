# Home Assistant AI Mastery Setup Guide

Welcome to the **Home Assistant AI Mastery** project! This guide will help you get started with setting up your AI-powered smart home.

## Quick Start (5 Minutes)

### Prerequisites
- Home Assistant **2025.10+** installed and running
- HACS (Home Assistant Community Store) installed
- Basic network knowledge
- Ollama installed (optional, for local LLM)

### Step 1: Clone or Download This Repository
```bash
git clone https://github.com/robertopotenza/homeassistance.git
cd homeassistance
```

### Step 2: Review Documentation
Start by reading the documentation files in order:
1. `docs/Home_Assistant_Mastery_Roadmap.md` - Understand the learning path
2. `docs/Home_Assistant_Mastery_Resources.md` - Browse available resources
3. `docs/ai-mastery-home-assistant.md` - Deep dive into AI integration

### Step 3: Copy Configuration Files
```bash
# Copy configuration files to your Home Assistant config directory
cp -r config/* /path/to/your/homeassistant/config/

# Update IP addresses and entity IDs in the files
```

### Step 4: Install Required Integrations

Via HACS:
- Home-LLM (for local AI)
- Mushroom Cards (for beautiful dashboards)
- Bubble Card (for touch-friendly UI)
- Sonos Card (for media control)

Via Settings → Integrations:
- Ollama (if using local LLM)
- OpenAI Conversation (if using cloud AI)
- Spotcast (for Spotify integration)

### Step 5: Set Up Ollama (Optional - Local AI)

**On Windows:**
```powershell
# Run the startup script
.\windows\StartOllama.ps1

# Or follow the full guide in the README
```

**On Linux:**
```bash
# Install Ollama
curl -fsSL https://ollama.com/install.sh | sh

# Pull a model
ollama pull llama3

# Start server
ollama serve
```

### Step 6: Import Dashboards
1. Go to **Settings → Dashboards → Add Dashboard**
2. Choose **YAML Mode**
3. Copy content from `config/dashboards/ai_voice_dashboard.yaml`
4. Customize entity IDs

### Step 7: Import Node-RED Flows (Optional)
1. Open Node-RED (usually at `http://homeassistant.local:1880`)
2. Menu → Import → Select file
3. Import `node-red/flows/gpt_anomaly_flow.json`
4. Configure HA server and OpenAI credentials
5. Deploy

## Repository Structure

```
homeassistance/
├── config/                    # Home Assistant configuration files
│   ├── automations/          # YAML automation files
│   ├── dashboards/           # Lovelace UI configs
│   ├── configuration.yaml    # Main config
│   ├── intent_scripts.yaml   # Voice command actions
│   └── rest_command.yaml     # REST API commands
│
├── docs/                      # Documentation
│   ├── ai-mastery-home-assistant.md
│   ├── Home_Assistant_Mastery_Roadmap.md
│   └── Home_Assistant_Mastery_Resources.md
│
├── node-red/                  # Node-RED flows
│   └── flows/
│       └── gpt_anomaly_flow.json
│
├── scripts/                   # Helper scripts
│   ├── ollama_manager.sh     # Manage Ollama models
│   └── test_voice_pipeline.py # Test voice commands
│
├── windows/                   # Windows-specific files
│   └── StartOllama.ps1       # Auto-start Ollama
│
├── www/                       # Custom web resources
│   └── README.md
│
├── .gitignore                # Git ignore rules
├── README.md                 # Main documentation
└── setup-guide.md           # This file
```

## Configuration Customization

### Update IP Addresses
Replace `192.168.4.23` with your Ollama server IP in:
- `config/configuration.yaml`
- `config/rest_command.yaml`
- `windows/StartOllama.ps1`

Replace `192.168.4.139` with your Home Assistant IP in:
- `scripts/test_voice_pipeline.py`

### Update Entity IDs
Replace placeholder entities with your actual devices:
- `media_player.sonos_living` → Your Sonos entity
- `binary_sensor.front_door` → Your door sensor
- `light.living_room` → Your lights

### Add Your Tokens
- **Long-Lived Access Token**: Get from HA profile, add to `scripts/test_voice_pipeline.py`
- **OpenAI API Key**: Add in Settings → Integrations
- **Spotify Credentials**: Required for Spotcast

## Testing Your Setup

### Test Voice Pipeline
```bash
cd scripts
python3 test_voice_pipeline.py "What's the weather?"
```

### Test Ollama
```bash
cd scripts
./ollama_manager.sh list
./ollama_manager.sh test llama3
```

### Test Automation
1. Go to **Developer Tools → Services**
2. Call `automation.trigger`
3. Entity: `automation.ai_media_classifier`
4. Check **Developer Tools → Traces**

## Learning Path

Follow the **Home Assistant Mastery Roadmap** (7 levels):

1. **Level 1** - Foundations (Entities, Basic Automations)
2. **Level 2** - HACS (Custom Components)
3. **Level 3** - Automations & Logic (YAML, Templates)
4. **Level 4** - Dashboard Design (Mushroom, Bubble)
5. **Level 5** - Hardware & Integrations (Zigbee, MQTT)
6. **Level 6** - Advanced / AI / Integration (This project!)
7. **Level 7** - Reliability & Security (Backups, Monitoring)

## Common Issues

### Ollama Not Accessible
- Check firewall rules
- Verify `OLLAMA_HOST` environment variable
- Test with: `curl http://localhost:11434/api/tags`

### Voice Commands Not Working
- Check conversation agent is configured
- Verify entities are exposed to Assist
- Test with Developer Tools → Conversation

### Dashboard Not Showing
- Install required custom cards via HACS
- Clear browser cache (Ctrl+F5)
- Check for YAML syntax errors

### Node-RED Not Connecting
- Generate long-lived access token
- Configure Home Assistant server in Node-RED
- Check Node-RED logs for errors

## Next Steps

1. **Customize Automations** - Modify `config/automations/` for your needs
2. **Build Dashboards** - Create personalized views in `config/dashboards/`
3. **Add More AI** - Explore Frigate, Compreface, or other AI tools
4. **Join Community** - Share your setup in Home Assistant forums
5. **Contribute** - Submit PRs with improvements!

## Resources

- [Home Assistant Documentation](https://www.home-assistant.io/docs/)
- [HACS](https://www.hacs.xyz/)
- [Ollama](https://ollama.com/)
- [Node-RED Guide](https://nodered.org/docs/)
- [Home Assistant Community](https://community.home-assistant.io/)

## Need Help?

- Review `docs/` folder for detailed guides
- Check README files in each directory
- Ask in Home Assistant community forums
- Open an issue on GitHub

## Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

MIT License - Feel free to use, modify, and share!

---

**Ready to build your AI-powered smart home? Let's get started!** 🚀
