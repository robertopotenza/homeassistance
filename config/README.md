# Home Assistant Configuration

This directory contains Home Assistant configuration files.

## Structure

- **automations/** - YAML automation files
  - `ai_media_classifier.yaml` - AI-powered media classification and control
- **dashboards/** - Lovelace dashboard configurations
  - `ai_voice_dashboard.yaml` - Voice control dashboard with Mushroom + Bubble cards
  - `sonos_ai_control.yaml` - Sonos + Spotcast + TTS control panel
- **configuration.yaml** - Main Home Assistant configuration (includes AI + Intent config)
- **intent_scripts.yaml** - Custom intent actions for voice control
- **rest_command.yaml** - REST API commands (e.g., Ollama chat)

## Usage

1. Copy these files to your Home Assistant `/config/` directory
2. Customize entity IDs and IP addresses for your setup
3. Reload YAML configuration from Developer Tools
4. Test automations and integrations

## Quick Reload

After editing config files:
- **Settings → System → Developer Tools → YAML**
- Select appropriate reload option (no restart needed for most changes)
