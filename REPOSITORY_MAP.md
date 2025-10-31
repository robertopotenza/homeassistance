# Repository Map

Visual guide to the repository structure and organization.

## 📂 Directory Tree

```
homeassistance/                       # Root directory
│
├── 📄 Core Documentation              # Start here!
│   ├── README.md                     # Main project overview
│   ├── setup-guide.md                # Step-by-step setup
│   ├── AI_AGENT_GUIDE.md             # For AI agents
│   ├── CONTRIBUTING.md               # Contribution guidelines
│   ├── LICENSE                       # MIT License
│   └── REPOSITORY_MAP.md             # This file
│
├── 📚 docs/                          # Extended documentation
│   ├── ai-mastery-home-assistant.md  # AI integration guide
│   ├── Home_Assistant_Mastery_Roadmap.md  # Learning path
│   └── Home_Assistant_Mastery_Resources.md  # External resources
│
├── ⚙️ config/                        # Home Assistant configs
│   ├── README.md                     # Config directory guide
│   ├── configuration.yaml            # Main HA config
│   ├── intent_scripts.yaml           # Voice commands
│   ├── rest_command.yaml             # REST APIs
│   │
│   ├── automations/                  # Automation files
│   │   ├── README.md
│   │   └── ai_media_classifier.yaml  # Example automation
│   │
│   └── dashboards/                   # Dashboard configs
│       ├── README.md
│       ├── ai_voice_dashboard.yaml   # Voice UI
│       └── sonos_ai_control.yaml     # Media control
│
├── 🔄 node-red/                      # Node-RED flows
│   └── flows/
│       ├── README.md
│       └── gpt_anomaly_flow.json     # AI anomaly detector
│
├── 🔧 scripts/                       # Helper utilities
│   ├── README.md
│   ├── ollama_manager.sh             # Manage AI models
│   └── test_voice_pipeline.py        # Test voice commands
│
├── 🪟 windows/                       # Windows-specific
│   ├── README.md
│   └── StartOllama.ps1               # Auto-start script
│
├── 🌐 www/                           # Web resources
│   └── README.md                     # WWW directory guide
│
└── .gitignore                        # Git ignore rules
```

## 🗺️ Navigation Paths

### For Users

**Getting Started:**
```
README.md → setup-guide.md → config/ → Test setup
```

**Learning Path:**
```
docs/Home_Assistant_Mastery_Roadmap.md → docs/ai-mastery-home-assistant.md → Practice
```

**Installing Configurations:**
```
config/README.md → Copy files → Update entity IDs → Test
```

### For Developers

**Contributing:**
```
CONTRIBUTING.md → Fork → Make changes → Test → PR
```

**Understanding Structure:**
```
AI_AGENT_GUIDE.md → Explore directories → Read README files → Code
```

**Adding Features:**
```
Identify directory → Check README → Add files → Update docs → Test
```

### For AI Agents

**Navigation:**
```
AI_AGENT_GUIDE.md → Directory READMEs → File comments → Context
```

**Task Execution:**
```
Understand task → Find relevant files → Read patterns → Implement → Validate
```

## 🎯 Quick Reference

### Documentation Files
| File | Purpose | Audience |
|------|---------|----------|
| `README.md` | Project overview | Everyone |
| `setup-guide.md` | Installation steps | End users |
| `AI_AGENT_GUIDE.md` | Navigation guide | AI agents |
| `CONTRIBUTING.md` | How to contribute | Contributors |
| `REPOSITORY_MAP.md` | Structure overview | Everyone |

### Configuration Files
| File | Purpose | Required |
|------|---------|----------|
| `config/configuration.yaml` | Main HA config | Yes |
| `config/intent_scripts.yaml` | Voice commands | Optional |
| `config/rest_command.yaml` | REST APIs | Optional |
| `config/automations/*.yaml` | Automation rules | Optional |
| `config/dashboards/*.yaml` | UI configs | Optional |

### Utility Files
| File | Purpose | Platform |
|------|---------|----------|
| `scripts/ollama_manager.sh` | Model management | Linux/Mac |
| `scripts/test_voice_pipeline.py` | Voice testing | Cross-platform |
| `windows/StartOllama.ps1` | Auto-start | Windows |

## 🔍 Finding What You Need

### "I want to set up the project"
→ Start with `setup-guide.md`

### "I want to understand the learning path"
→ Read `docs/Home_Assistant_Mastery_Roadmap.md`

### "I want to add an automation"
→ Check `config/automations/README.md` and examples

### "I want to create a dashboard"
→ Look at `config/dashboards/` for examples

### "I want to use Node-RED"
→ Import from `node-red/flows/`

### "I want to manage Ollama models"
→ Run `scripts/ollama_manager.sh`

### "I want to test voice commands"
→ Use `scripts/test_voice_pipeline.py`

### "I want to contribute"
→ Read `CONTRIBUTING.md`

### "I'm an AI agent navigating this repo"
→ Follow `AI_AGENT_GUIDE.md`

## 📊 File Count Summary

- **Total Files**: 27
- **Documentation**: 12 (including READMEs)
- **Configuration**: 6 YAML files
- **Scripts**: 3 (2 shell, 1 Python)
- **Node-RED Flows**: 1
- **Other**: 5 (LICENSE, .gitignore, etc.)

## 🏷️ File Categories

### Essential (Read First)
- README.md
- setup-guide.md
- AI_AGENT_GUIDE.md (for AI agents)

### Reference Documentation
- docs/*.md
- All README.md files

### Implementation Files
- config/**/*.yaml
- node-red/flows/*.json
- scripts/*

### Project Management
- CONTRIBUTING.md
- LICENSE
- .gitignore

## 🚦 Status Indicators

- ✅ **Complete** - Fully documented and tested
- 📝 **In Progress** - Under development
- 🎯 **Planned** - Future additions

Current Status: ✅ **Complete** - Repository fully organized!

## 🔗 External Links

Referenced in documentation:
- [Home Assistant](https://www.home-assistant.io/)
- [HACS](https://www.hacs.xyz/)
- [Ollama](https://ollama.com/)
- [Node-RED](https://nodered.org/)

## 📝 Notes

- Every directory has a README.md for self-documentation
- Configuration files use placeholders (update for your setup)
- Scripts are executable and documented
- All code follows established patterns
- Security-sensitive files are in .gitignore

## 🎓 Learning Resources

Located in `docs/Home_Assistant_Mastery_Resources.md`:
- Official documentation links
- Video tutorials
- Community resources
- Best practices

---

**Need help navigating?** Check the relevant README.md in each directory!
