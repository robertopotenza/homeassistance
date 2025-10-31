# -----------------------------------------------
# Auto-start Ollama for network access
# Author: Roberto Potenza
# -----------------------------------------------

# 1. Bind Ollama to LAN
$env:OLLAMA_HOST = "0.0.0.0:11434"

# 2. Open firewall (ignore if already exists)
Try {
    netsh advfirewall firewall add rule name="Ollama API" dir=in action=allow protocol=TCP localport=11434 | Out-Null
    Write-Output "Firewall rule added successfully"
} Catch {
    Write-Output "Firewall rule already exists or could not be added"
}

# 3. Kill any existing Ollama processes
Try {
    Stop-Process -Name "ollama" -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
} Catch {}

# 4. Start Ollama service quietly
$ollamaPath = "$env:LOCALAPPDATA\Programs\Ollama\ollama.exe"

if (Test-Path $ollamaPath) {
    Start-Process -NoNewWindow -FilePath $ollamaPath -ArgumentList "serve"
    Write-Output "Ollama started and listening on 0.0.0.0:11434"
} else {
    Write-Error "Ollama executable not found at: $ollamaPath"
    Write-Output "Please verify Ollama installation path"
}

# 5. Wait and verify
Start-Sleep -Seconds 3

# Check if Ollama is running
$ollamaProcess = Get-Process -Name "ollama" -ErrorAction SilentlyContinue
if ($ollamaProcess) {
    Write-Output "✓ Ollama is running (PID: $($ollamaProcess.Id))"
} else {
    Write-Warning "⚠ Ollama process not detected"
}

# 6. Test connectivity
Try {
    $response = Invoke-WebRequest -Uri "http://localhost:11434/api/tags" -Method Get -TimeoutSec 5
    Write-Output "✓ Ollama API is accessible"
} Catch {
    Write-Warning "⚠ Could not connect to Ollama API"
}
