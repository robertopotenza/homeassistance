# Windows Scripts

This directory contains Windows-specific scripts for Home Assistant integration.

## Available Scripts

### StartOllama.ps1
PowerShell script to automatically start Ollama with network access

**Features:**
- Binds Ollama to all network interfaces (0.0.0.0:11434)
- Configures Windows Firewall
- Auto-restarts on system boot
- Verifies successful startup

**Installation:**

1. **Copy script to a permanent location:**
   ```
   C:\Users\YourUsername\Documents\StartOllama.ps1
   ```

2. **Create startup shortcut:**
   - Press `Win+R` and type `shell:startup`
   - Create a new shortcut with target:
   ```
   powershell.exe -ExecutionPolicy Bypass -File "C:\Users\YourUsername\Documents\StartOllama.ps1"
   ```

3. **Test the script:**
   ```powershell
   .\StartOllama.ps1
   ```

**Verification:**
```powershell
# Check if Ollama is listening on network
netstat -ano | findstr 11434

# Test from Home Assistant
curl http://192.168.4.23:11434/api/tags
```

## Troubleshooting

### Ollama not starting
- Check execution policy: `Get-ExecutionPolicy`
- Run PowerShell as Administrator
- Verify Ollama installation path

### Firewall blocking connections
- Manually add firewall rule:
  ```powershell
  netsh advfirewall firewall add rule name="Ollama API" dir=in action=allow protocol=TCP localport=11434
  ```

### Cannot connect from Home Assistant
- Verify Windows firewall is not blocking
- Check network connectivity: `ping 192.168.4.23`
- Ensure OLLAMA_HOST environment variable is set

## Security Notes

- Only expose Ollama on trusted networks
- Consider using VPN for remote access
- Do not expose port 11434 to the internet
- Keep Ollama updated to latest version

## Alternative: Run as Windows Service

For more reliable operation, consider setting up Ollama as a Windows service using NSSM (Non-Sucking Service Manager).
