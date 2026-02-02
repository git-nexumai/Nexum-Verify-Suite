
# Script de Verificación para NexumAI v2.2 Suite
# "Nexum Doctor: Integrity Check"

$ErrorActionPreference = "Stop"
$TestProjectName = "Nexum-Verify-Suite"
$TestGAID = "G-NEXUMTEST"
$RootDir = Get-Location

function Write-Pass { param($txt) Write-Host "   ✅ PASS: $txt" -ForegroundColor Green }
function Write-Fail { param($txt) Write-Host "   ❌ FAIL: $txt" -ForegroundColor Red; exit 1 }

Write-Host "`n🕵️ NEXUM SYSTEM DIAGNOSTICS v2.2" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Gray

# 1. Limpieza inicial
if (Test-Path $TestProjectName) {
    Remove-Item -Path $TestProjectName -Recurse -Force
}

# 2. Roadmap Check (Critical)
if (Test-Path ".nexum\docs\NEXUM_ROADMAP_2026.md") {
    Write-Pass "Roadmap 2026 secured in .nexum/docs/"
}
else {
    Write-Fail "NEXUM_ROADMAP_2026.md MÍSSING!"
}

# 3. Project Creation Test
Write-Host "`n🧪 Testing Project Creation Logic..." -ForegroundColor Cyan
& .\.nexum\skills\nexum-ops\scripts\Start-NexumProject.ps1 -ProjectName $TestProjectName -NoDeploy -AnalyticsID $TestGAID

if (Test-Path $TestProjectName) {
    Write-Pass "Project directory created."
}
else {
    Write-Fail "Project directory creation failed."
}

# 4. Control Center Check
if (Test-Path "$TestProjectName\DASHBOARD.html") {
    $dash = Get-Content "$TestProjectName\DASHBOARD.html" -Raw
    if ($dash -match "Nexum Control Center") {
        Write-Pass "DASHBOARD.html generated with correct template."
    }
    else {
        Write-Fail "DASHBOARD.html content invalid."
    }
}
else {
    Write-Fail "DASHBOARD.html not generated."
}

# 5. Analytics Check
$idx = Get-Content "$TestProjectName\index.html" -Raw
if ($idx -match $TestGAID) {
    Write-Pass "Google Analytics ($TestGAID) injected."
}
else {
    Write-Fail "GA injection failed."
}

# 6. SEO Enforcer Test
Write-Host "`n🧪 Testing SEO Enforcer..." -ForegroundColor Cyan
Push-Location $TestProjectName
& ..\.nexum\skills\nexum-seo-enforcer\scripts\Generate-SEO.ps1 -Domain "verify.test"
if (Test-Path "robots.txt") { Write-Pass "robots.txt generated." } else { Write-Fail "robots.txt generation failed." }
if (Test-Path "sitemap.xml") {
    $sm = Get-Content "sitemap.xml" -Raw
    if ($sm -match "index.html") { Write-Pass "sitemap.xml generated correctly." }
    else { Write-Fail "sitemap.xml content invalid." }
}
else { Write-Fail "sitemap.xml generation failed." }
Pop-Location

# 7. Cleanup
Remove-Item -Path $TestProjectName -Recurse -Force
Write-Host "`n✨ ALL SYSTEMS NOMINAL. NEXUM SUITE v2.2 VERIFIED." -ForegroundColor Green
exit 0
