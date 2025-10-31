# Node-RED Flows

This directory contains Node-RED flow configurations for advanced automation logic.

## Available Flows

- **gpt_anomaly_flow.json** - GPT-powered anomaly detector
  - Monitors door sensors
  - Uses AI to analyze suspicious events
  - Sends notifications for high-priority alerts

## Installation

1. Open Node-RED (usually at `http://homeassistant.local:1880`)
2. Click menu → Import
3. Select "Import from file" or paste JSON content
4. Deploy the flow

## Required Nodes (Install via Palette Manager)

- `node-red-contrib-home-assistant-websocket` - HA integration
- `node-red-contrib-openai` - GPT API calls
- `node-red-contrib-langchain` *(optional)* - Advanced AI chains

## Configuration

1. Add your Home Assistant server connection
2. Configure OpenAI API key in credentials
3. Update entity IDs (e.g., `binary_sensor.front_door`)
4. Test the flow with Developer Tools

## Usage Tips

- Use **debug nodes** to troubleshoot
- Check **Node-RED logs** for errors
- Use **inject nodes** to manually trigger flows
