<#
.SYNOPSIS
    Verifica y asegura autenticación con NotebookLM
    
.DESCRIPTION
    Este script ejecuta el proceso de autenticación interactiva de NotebookLM.
    Abrirá Chrome automáticamente para capturar las credenciales necesarias.
#>

Write-Host "`n🔐 AUTENTICACIÓN NOTEBOOKLM" -ForegroundColor Magenta
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

if (-not (Get-Command notebooklm-mcp-auth -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Error: notebooklm-mcp no está instalado." -ForegroundColor Red
    Write-Host "   Instálalo con: npm install -g notebooklm-mcp" -ForegroundColor Yellow
    exit 1
}

Write-Host "ℹ️  Se abrirá Chrome en modo automático." -ForegroundColor Cyan
Write-Host "ℹ️  Sigue las instrucciones en pantalla para:" -ForegroundColor Cyan
Write-Host "   1. Iniciar sesión en Google (si no estás logueado)" -ForegroundColor Gray
Write-Host "   2. Navegar a NotebookLM" -ForegroundColor Gray
Write-Host "   3. El script capturará las credenciales automáticamente" -ForegroundColor Gray
Write-Host "`nPresiona ENTER para continuar..." -ForegroundColor Yellow
Read-Host

# Ejecutar auth interactivo
notebooklm-mcp-auth

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ AUTENTICACIÓN EXITOSA" -ForegroundColor Green
    Write-Host "   El agente ahora tiene acceso a NotebookLM." -ForegroundColor Gray
}
else {
    Write-Host "`n⚠️ ADVERTENCIA: Posible error en autenticación." -ForegroundColor Yellow
    Write-Host "   Verifica que seguiste todos los pasos en el navegador." -ForegroundColor Gray
}
