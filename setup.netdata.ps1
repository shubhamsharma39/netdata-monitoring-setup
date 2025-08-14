Write-Host "🚀 Netdata Setup Starting..."

# Docker check
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Docker not found. Please install Docker Desktop and restart PowerShell."
    exit
} else {
    Write-Host "✅ Docker already installed."
}

# Pull & run Netdata container
Write-Host "📥 Pulling Netdata image..."
docker pull netdata/netdata

Write-Host "▶️ Running Netdata container..."
docker run -d `
  --name=netdata `
  -p 19999:19999 `
  --cap-add=SYS_PTRACE `
  --security-opt apparmor=unconfined `
  netdata/netdata

# Show container status
docker ps | findstr netdata

Write-Host "✅ Netdata is running!"
Write-Host "🌐 Access the dashboard at: http://localhost:19999"
