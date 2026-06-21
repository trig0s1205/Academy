#!/usr/bin/env pwsh
# Script de inicio rápido para desarrollo local

Write-Host "`n🚀 Academy - Inicio de desarrollo local`n" -ForegroundColor Cyan

# Verificar que Docker esté corriendo
Write-Host "Verificando Docker..." -ForegroundColor Yellow
$dockerRunning = docker info 2>&1 | Select-String "Server Version"
if (-not $dockerRunning) {
    Write-Host "❌ Docker Desktop no está corriendo. Inícialo primero." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Docker está corriendo" -ForegroundColor Green

# Levantar PostgreSQL y Redis
Write-Host "`nLevantando PostgreSQL y Redis..." -ForegroundColor Yellow
docker compose up -d postgres redis

# Esperar a que estén saludables
Write-Host "Esperando a que los servicios estén listos..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

$status = docker compose ps --format json | ConvertFrom-Json
$healthy = $status | Where-Object { $_.Health -eq "healthy" }
if ($healthy.Count -eq 2) {
    Write-Host "✅ PostgreSQL y Redis están listos" -ForegroundColor Green
} else {
    Write-Host "⚠️  Verificando estado de servicios..." -ForegroundColor Yellow
    docker compose ps
}

Write-Host "`n📊 Servicios disponibles:" -ForegroundColor Cyan
Write-Host "  - PostgreSQL: localhost:5435" -ForegroundColor White
Write-Host "  - Redis: localhost:6379" -ForegroundColor White

Write-Host "`n📝 Siguiente paso:" -ForegroundColor Cyan
Write-Host "  cd backend" -ForegroundColor White
Write-Host "  pnpm dev" -ForegroundColor White

Write-Host "`n💡 Comandos útiles:" -ForegroundColor Cyan
Write-Host "  docker compose logs -f          # Ver logs" -ForegroundColor White
Write-Host "  docker compose down             # Detener servicios" -ForegroundColor White
Write-Host "  docker compose ps               # Ver estado" -ForegroundColor White
Write-Host ""
