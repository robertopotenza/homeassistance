# Scripts Directory

This directory contains helper scripts for managing and testing Home Assistant integrations.

## Available Scripts

### ollama_manager.sh
Bash script for managing Ollama models

**Usage:**
```bash
./ollama_manager.sh list              # List installed models
./ollama_manager.sh pull llama3       # Download a model
./ollama_manager.sh test llama3       # Test a model
./ollama_manager.sh remove llama3     # Remove a model
```

**Requirements:**
- `curl` - HTTP client
- `jq` - JSON processor
- Ollama server running

### test_voice_pipeline.py
Python script for testing voice conversation processing

**Usage:**
```bash
# Run test suite
python3 test_voice_pipeline.py

# Test custom text
python3 test_voice_pipeline.py "What's the weather?"
```

**Requirements:**
- Python 3.6+
- `requests` library (`pip install requests`)
- Home Assistant long-lived access token

**Configuration:**
Edit the script to set:
- `HA_URL` - Your Home Assistant URL
- `HA_TOKEN` - Your long-lived access token

## Making Scripts Executable

```bash
chmod +x ollama_manager.sh
chmod +x test_voice_pipeline.py
```

## Notes

- Replace placeholder values (IP addresses, tokens) before using
- Test scripts in a safe environment first
- Keep access tokens secure and never commit them to version control
