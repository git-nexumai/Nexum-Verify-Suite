# NEXUM AI: ARCHITECTURE SETUP SCRIPT v2.1 PRO
# "Resultados increibles, errores minimos, velocidad maxima"

Write-Host "`nIniciando Instalacion de Arquitectura Nexum AI PRO..." -ForegroundColor Cyan

# 1. Verificar Estructura Base
if (Test-Path ".nexum") {
    Write-Host "[OK] Carpeta .nexum detectada." -ForegroundColor Green
}
else {
    Write-Host "[ERROR] No se encuentra la carpeta .nexum. Asegurate de haber clonado el repositorio correctamente." -ForegroundColor Red
    exit 1
}

# 2. Sincronizar Reglas de Sistema (.cursorrules)
Write-Host "Sincronizando Reglas de Sistema (.cursorrules)..." -ForegroundColor Yellow
if (Test-Path ".nexum/.cursorrules") {
    Copy-Item ".nexum/.cursorrules" "./.cursorrules" -Force
    Write-Host "[OK] .cursorrules actualizado en la raiz del proyecto." -ForegroundColor Green
}
else {
    Write-Host "[WARN] No se encontro .nexum/.cursorrules." -ForegroundColor Yellow
}

# 3. Verificar Skills Senior
$skills = Get-ChildItem ".nexum/skills"
Write-Host "Cargando $($skills.Count) Skills Senior..." -ForegroundColor Cyan
foreach ($skill in $skills) {
    Write-Host "   -> $($skill.Name) [ACTIVA]" -ForegroundColor Gray
}

# 4. Verificacion de Salud (Health Check)
Write-Host "Ejecutando Health Check..." -ForegroundColor Yellow
if (Test-Path ".nexum/docs/HEALTH_CHECK.md") {
    Write-Host "[OK] Protocolo HEALTH_CHECK detectado." -ForegroundColor Green
}

# 5. Verificacion de NotebookLM MCP
Write-Host "Verificando NotebookLM MCP..." -ForegroundColor Yellow
$mcpCheck = Get-Command notebooklm-mcp -ErrorAction SilentlyContinue
if ($mcpCheck) {
    Write-Host "[OK] NotebookLM MCP detectado globalmente." -ForegroundColor Green
    
    # Ofrecer autenticacion automatica
    $authChoice = Read-Host "   Verificar autenticacion ahora? (Y/n)"
    if ($authChoice -ne 'n') {
        Write-Host "   Abriendo Chrome para autenticacion..." -ForegroundColor Cyan
        notebooklm-mcp-auth
        if ($LASTEXITCODE -eq 0) {
            Write-Host "   [OK] Autenticacion completada." -ForegroundColor Green
        }
    }
}
else {
    Write-Host "[WARN] notebooklm-mcp no detectado en el PATH global. Recuerda instalarlo con 'npm install -g notebooklm-mcp'" -ForegroundColor Yellow
}

# 6. Verificacion Hyper-Drive
Write-Host "Verificando Hyper-Drive..." -ForegroundColor Yellow
if (Test-Path ".nexum/skills/nexum-ops/scripts/Start-NexumProject.ps1") {
    Write-Host "[OK] Hyper-Drive (Generador) detectado." -ForegroundColor Green
}
if (Test-Path ".nexum/skills/nexum-ops/scripts/Deploy-Nexum.ps1") {
    Write-Host "[OK] Hyper-Drive (Deployer) detectado." -ForegroundColor Green
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "CEREBRO NEXUM ACTIVADO EXITOSAMENTE" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Siguientes pasos:" -ForegroundColor Gray
Write-Host "1. Abre un nuevo chat para que el Agente lea las nuevas reglas." -ForegroundColor White
Write-Host "2. Consulta el README.md en .nexum para guias avanzadas." -ForegroundColor White
