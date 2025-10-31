# AI Agent Navigation Guide

This document provides guidance for AI agents to efficiently navigate and work with this repository.

## Repository Purpose

This is a **Home Assistant AI Mastery** project containing:
- Configuration files for Home Assistant
- Documentation and learning resources
- Automation scripts and flows
- Helper tools and utilities

## Navigation Map for AI Agents

### 🔍 Where to Find Things

| What You Need | Location | Description |
|---------------|----------|-------------|
| **Getting Started** | `setup-guide.md` | Step-by-step setup instructions |
| **Main Documentation** | `README.md` | Overview and system summary |
| **Learning Path** | `docs/Home_Assistant_Mastery_Roadmap.md` | 7-level mastery roadmap |
| **Resources** | `docs/Home_Assistant_Mastery_Resources.md` | External links and references |
| **AI Integration Guide** | `docs/ai-mastery-home-assistant.md` | Detailed AI setup instructions |

### 📁 Directory-Specific Documentation

Every major directory has a `README.md` that explains:
- Purpose of the directory
- File descriptions
- Installation/usage instructions
- Configuration requirements

**Quick access to directory READMEs:**
- `config/README.md` - Home Assistant configuration
- `config/automations/README.md` - Automation files
- `config/dashboards/README.md` - Dashboard configurations
- `node-red/flows/README.md` - Node-RED flows
- `scripts/README.md` - Helper scripts
- `windows/README.md` - Windows-specific files
- `www/README.md` - Custom web resources

## File Types and Their Purposes

### Configuration Files (.yaml)
- **Location**: `config/`
- **Purpose**: Home Assistant configuration
- **Key Files**:
  - `configuration.yaml` - Main config with AI integration
  - `intent_scripts.yaml` - Voice command definitions
  - `rest_command.yaml` - REST API commands

### Automation Files (.yaml)
- **Location**: `config/automations/`
- **Purpose**: Home Assistant automation rules
- **Example**: `ai_media_classifier.yaml` - AI-powered media control

### Dashboard Files (.yaml)
- **Location**: `config/dashboards/`
- **Purpose**: Lovelace UI configurations
- **Examples**:
  - `ai_voice_dashboard.yaml` - Voice control interface
  - `sonos_ai_control.yaml` - Media player control

### Node-RED Flows (.json)
- **Location**: `node-red/flows/`
- **Purpose**: Visual automation flows
- **Example**: `gpt_anomaly_flow.json` - AI anomaly detection

### Scripts (.sh, .py)
- **Location**: `scripts/`
- **Purpose**: Helper utilities
- **Examples**:
  - `ollama_manager.sh` - Manage AI models
  - `test_voice_pipeline.py` - Test voice commands

### Windows Scripts (.ps1)
- **Location**: `windows/`
- **Purpose**: Windows-specific automation
- **Example**: `StartOllama.ps1` - Auto-start Ollama server

## Common Tasks for AI Agents

### Task: Adding a New Automation
1. Create file in `config/automations/`
2. Follow YAML structure from `ai_media_classifier.yaml`
3. Update `config/automations/README.md` if needed
4. Test with Home Assistant validation

### Task: Creating a New Dashboard
1. Create file in `config/dashboards/`
2. Use examples from existing dashboards
3. Document custom cards in `config/dashboards/README.md`
4. Reference custom resources in `www/`

### Task: Adding a Helper Script
1. Create file in `scripts/`
2. Make executable: `chmod +x script.sh`
3. Document usage in `scripts/README.md`
4. Add to `.gitignore` if generates temporary files

### Task: Updating Documentation
1. Identify relevant file in `docs/`
2. Update markdown content
3. Maintain consistent formatting
4. Update links if file locations change

## Important Configuration Values

### IP Addresses (Update for Your Setup)
- **Ollama Server**: Currently `192.168.4.23:11434`
  - Found in: `config/configuration.yaml`, `config/rest_command.yaml`
- **Home Assistant**: Currently `192.168.4.139`
  - Found in: `scripts/test_voice_pipeline.py`

### Entity IDs (Customize for Your Devices)
- **Media Player**: `media_player.sonos_living`
  - Used in: Automations, dashboards, intent scripts
- **Door Sensor**: `binary_sensor.front_door`
  - Used in: Node-RED flows
- **Voice Assistant**: `binary_sensor.voice_assistant_listening`
  - Used in: Dashboards

### API Keys and Tokens (Keep Secure!)
- **OpenAI API Key**: Add via Home Assistant integrations
- **Long-Lived Access Token**: Generate from HA profile
  - Used in: `scripts/test_voice_pipeline.py`
- **Spotify Credentials**: Required for Spotcast
  - Add to: `config/configuration.yaml`

## File Naming Conventions

- **YAML files**: Use lowercase with underscores (e.g., `ai_media_classifier.yaml`)
- **Markdown files**: Use Title Case with underscores (e.g., `Home_Assistant_Mastery_Roadmap.md`)
- **Scripts**: Use lowercase with underscores (e.g., `ollama_manager.sh`)
- **Directories**: Use lowercase (e.g., `config`, `scripts`, `node-red`)

## Security Best Practices

### Files to NEVER Commit
- `secrets.yaml` - Contains passwords and tokens
- `*.db` - Home Assistant database files
- `.storage/` - Home Assistant storage
- `*.log` - Log files
- `*_token`, `*_secret` - Credential files

### Files Already Ignored
Check `.gitignore` for complete list of ignored patterns.

## Testing Changes

### Before Committing
1. **YAML Validation**: Home Assistant → Developer Tools → Check Configuration
2. **Automation Testing**: Use automation traces
3. **Script Testing**: Run scripts in safe environment
4. **Documentation**: Verify markdown renders correctly

### Local Testing
```bash
# Test YAML syntax
yamllint config/

# Test Python scripts
python3 -m pytest scripts/

# Test bash scripts
shellcheck scripts/*.sh
```

## Dependencies

### Required Integrations (Install via HACS)
- Home-LLM
- Mushroom Cards
- Bubble Card
- Sonos Card
- Spotcast

### Required Add-ons
- Node-RED
- Wyoming-Whisper
- Wyoming-Piper
- Ollama (optional, for local AI)

### Python Dependencies
```bash
pip install requests  # For test_voice_pipeline.py
```

### System Requirements
- `curl` - HTTP client (for scripts)
- `jq` - JSON processor (for scripts)
- `git` - Version control

## AI Agent Best Practices

### When Reading
1. Start with `README.md` for overview
2. Check directory-specific README for details
3. Read inline comments in code files
4. Reference setup-guide.md for context

### When Writing
1. Follow existing naming conventions
2. Add comments for complex logic
3. Update relevant README files
4. Test changes before committing

### When Organizing
1. Keep files in appropriate directories
2. Create README for new directories
3. Update main README if structure changes
4. Maintain logical hierarchy

## Common Patterns

### YAML Automation Pattern
```yaml
- alias: "Automation Name"
  description: "What it does"
  trigger:
    - platform: ...
  condition:
    - condition: ...
  action:
    - service: ...
  mode: queued
```

### Dashboard Card Pattern
```yaml
type: custom:card-type
entity: entity_id
name: Display Name
icon: mdi:icon-name
```

### Script Header Pattern
```bash
#!/bin/bash
# Script Name
# Purpose and description

# Main functionality
```

## Version Information

- **Last Updated**: 2025-10-31
- **Home Assistant Version**: 2025.10+
- **Repository Version**: 1.0.0 (Initial organized structure)

## Getting Help

1. **Check Documentation**: Start with relevant README
2. **Review Examples**: Look at existing files for patterns
3. **Validate Syntax**: Use Home Assistant validation tools
4. **Test Incrementally**: Make small changes and test
5. **Ask Questions**: Open GitHub issues for clarification

---

**This guide ensures AI agents can efficiently navigate, understand, and contribute to the repository while maintaining consistency and quality.**
