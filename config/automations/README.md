# Automations Directory

This folder contains YAML automation files for Home Assistant.

## Available Automations

- **ai_media_classifier.yaml** - AI-powered media classification
  - Analyzes currently playing media
  - Automatically skips unwanted genres (e.g., country music)
  - Uses OpenAI or local LLM for classification

## Adding New Automations

1. Create a new `.yaml` file in this directory
2. Use the existing automation as a template
3. Reload automations from Developer Tools (no restart needed)

## Testing

Use **Developer Tools → Automation Traces** to debug and verify automation behavior.
