$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$ip = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -ne '127.0.0.1' -and $_.IPAddress -notlike '169.254*' -and $_.InterfaceAlias -notmatch 'Loopback' } | Select-Object -First 1 -ExpandProperty IPAddress
Write-Host 'Servidor local para Una cita con Maya' -ForegroundColor Cyan
Write-Host "En este computador: http://localhost:8000"
if ($ip) { Write-Host "En tu teléfono (misma Wi-Fi): http://${ip}:8000" -ForegroundColor Green }
Write-Host 'Mantén esta ventana abierta mientras juegas. Ctrl+C detiene el servidor.'
if (Get-Command py -ErrorAction SilentlyContinue) { py -m http.server 8000 --bind 0.0.0.0 }
else { python -m http.server 8000 --bind 0.0.0.0 }
