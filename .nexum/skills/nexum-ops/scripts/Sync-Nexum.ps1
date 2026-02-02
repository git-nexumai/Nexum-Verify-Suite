<#
.SYNOPSIS
    NexumAI Pro-Sync Script
    Automates: Add -> Commit -> Pull (Rebase) -> Push

.DESCRIPTION
    "Sincronía total, fricción cero"
    This script ensures your Nexum Brain or any Nexum Project is always synced with GitHub.
    It handles common 'rejected push' errors by automatically rebasing.
#>

param(
    [string]$Message = "Nexum Sync: Auto-update"
)

function Write-NexumStep { param($txt) Write-Host "`n➤ $txt" -ForegroundColor Cyan }
function Write-NexumSuccess { param($txt) Write-Host "✅ $txt" -ForegroundColor Green }
function Write-NexumError { param($txt) Write-Host "❌ $txt" -ForegroundColor Red }

Write-Host "🔄 INICIANDO PROTOCOLO DE SINCRONIZACIÓN..." -ForegroundColor Magenta

# 1. Verificar Git
if (-not (Test-Path ".git")) {
    Write-NexumError "No se detectó un repositorio Git en esta carpeta."
    exit 1
}

# 2. Preparar cambios locales
Write-NexumStep "Preparando cambios locales..."
git add .
$status = git status --porcelain
if (-not $status) {
    Write-Host "   No hay cambios locales para subir." -ForegroundColor Gray
} else {
    git commit -m "$Message" | Out-Null
    Write-NexumSuccess "Cambios locales guardados: $Message"
}

# 3. Pull con Rebase (La clave para evitar conflictos)
Write-NexumStep "Sincronizando con el servidor (Pull --Rebase)..."
git pull origin main --rebase
if ($LASTEXITCODE -ne 0) {
    Write-NexumError "Error durante la sincronización. Es posible que haya conflictos manuales."
    exit 1
}
Write-NexumSuccess "Sincronización con el remoto completada."

# 4. Push final
Write-NexumStep "Subiendo cambios a GitHub..."
git push origin main
if ($LASTEXITCODE -eq 0) {
    Write-NexumSuccess "TODO ESTÁ AL DÍA. Tu cerebro está en la nube."
} else {
    Write-NexumError "Error al subir cambios. Verifica tu conexión o permisos."
}
