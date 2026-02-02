<#
.SYNOPSIS
    NexumAI Safe-Deploy Script
    Enforces: Security Audit -> Health Check -> Visual QA -> Production Deploy

.DESCRIPTION
    "Trust, but Verify"
    This script prohibits deployment unless strict Nexum protocols are met.
    It acts as the "Gatekeeper" ensuring only high-quality code reaches production.
#>

# --- 0. HELPER FUNCTIONS ---
function Write-NexumStep { param($txt) Write-Host "`n➤ $txt" -ForegroundColor Cyan }
function Write-NexumSuccess { param($txt) Write-Host "✅ $txt" -ForegroundColor Green }
function Write-NexumError { param($txt) Write-Host "❌ $txt" -ForegroundColor Red }

Write-Host "🛡️ STARTING NEXUM SECURE DEPLOY PROTOCOL..." -ForegroundColor Magenta

# --- 1. SOLID ENFORCER: SECURITY AUDIT ---
Write-NexumStep "Phase 1: Security Audit (Solid Enforcer)"
if (Test-Path "package.json") {
    $audit = npm audit --audit-level=high 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-NexumSuccess "Security Scan Passed (0 High Vulnerabilities)."
    }
    else {
        Write-NexumError "Security Vulnerabilities Detected!"
        Write-Host $audit -ForegroundColor Red
        $confirm = Read-Host "⚠️ Security risks found. Force deploy anyway? (y/n)"
        if ($confirm -ne 'y') { exit 1 }
    }
}
else {
    Write-Warning "No package.json found. Skipping npm audit."
}

# --- 2. ARCHITECT: STRUCTURE VERIFICATION ---
Write-NexumStep "Phase 2: Architecture Integrity (Architect)"
if (Test-Path ".nexum") {
    Write-NexumSuccess "Nexum Brain Detected."
}
else {
    Write-NexumError "CRITICAL: .nexum folder missing. This project is not Nexum-Compliant."
    exit 1
}

# --- NEXUM v2.2: SEO ENFORCER ---
Write-NexumStep "Phase 2.5: SEO Infrastructure (SEO Enforcer)"
$seoScript = Join-Path $PSScriptRoot "..\..\nexum-seo-enforcer\scripts\Generate-SEO.ps1"
if (Test-Path $seoScript) {
    # Get production URL or default domain
    $domain = "yourdomain.com"
    if (Test-Path ".vercel\project.json") {
        $vercelConfig = Get-Content ".vercel\project.json" | ConvertFrom-Json
        $projectName = $vercelConfig.projectId
        # Typical Vercel URL: projectname.vercel.app
        $domain = "$projectName.vercel.app"
    }
    
    & $seoScript -Domain $domain
}
else {
    Write-Warning "SEO Enforcer script not found. Skipping SEO checks."
}

# --- NEXUM v2.2: PERFORMANCE GUARD ---
Write-NexumStep "Phase 2.75: Performance Audit (Performance Guard)"
Write-Host "[Note] Lighthouse audit requires a running dev server." -ForegroundColor Gray
Write-Host "Start your dev server (npm run dev) in another terminal, then press Enter." -ForegroundColor Yellow
Read-Host "Press Enter when dev server is ready"

$runLighthouse = Read-Host "Run Lighthouse audit? (Y/n)"
if ($runLighthouse -ne 'n') {
    $port = Read-Host "Enter dev server port (default: 3000)"
    if (-not $port) { $port = "3000" }
    
    Write-Host "Running Lighthouse audit on http://localhost:$port..." -ForegroundColor Yellow
    
    # Create reports directory
    if (-not (Test-Path ".nexum\reports")) {
        New-Item -ItemType Directory -Path ".nexum\reports" | Out-Null
    }
    
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $reportPath = ".nexum\reports\lighthouse-$timestamp"
    
    npx lighthouse "http://localhost:$port" `
        --only-categories=performance, accessibility, best-practices, seo `
        --output=html, json `
        --output-path="$reportPath" `
        --quiet
    
    if ($LASTEXITCODE -eq 0) {
        # Parse JSON results
        $jsonReport = Get-Content "$reportPath.report.json" | ConvertFrom-Json
        $perfScore = [math]::Round($jsonReport.categories.performance.score * 100)
        $a11yScore = [math]::Round($jsonReport.categories.accessibility.score * 100)
        $bpScore = [math]::Round($jsonReport.categories.'best-practices'.score * 100)
        $seoScore = [math]::Round($jsonReport.categories.seo.score * 100)
        
        Write-Host "`n--- LIGHTHOUSE SCORES ---" -ForegroundColor Cyan
        Write-Host "Performance:     $perfScore" -ForegroundColor $(if ($perfScore -ge 90) { "Green" } else { "Yellow" })
        Write-Host "Accessibility:   $a11yScore" -ForegroundColor $(if ($a11yScore -ge 95) { "Green" } else { "Yellow" })
        Write-Host "Best Practices:  $bpScore" -ForegroundColor $(if ($bpScore -ge 90) { "Green" } else { "Yellow" })
        Write-Host "SEO:             $seoScore" -ForegroundColor $(if ($seoScore -ge 95) { "Green" } else { "Yellow" })
        Write-Host "Report: $reportPath.report.html" -ForegroundColor Gray
        
        # Quality Gate Enforcement
        $failed = @()
        if ($perfScore -lt 90) { $failed += "Performance ($perfScore < 90)" }
        if ($a11yScore -lt 95) { $failed += "Accessibility ($a11yScore < 95)" }
        if ($bpScore -lt 90) { $failed += "Best Practices ($bpScore < 90)" }
        if ($seoScore -lt 95) { $failed += "SEO ($seoScore < 95)" }
        
        if ($failed.Count -gt 0) {
            Write-NexumError "Quality Gate Failed:"
            foreach ($f in $failed) {
                Write-Host "  - $f" -ForegroundColor Red
            }
            Write-Host "`nOpen the Lighthouse report for detailed recommendations:" -ForegroundColor Yellow
            Write-Host "  $reportPath.report.html" -ForegroundColor Cyan
            
            $override = Read-Host "`nOverride and deploy anyway? (y/N)"
            if ($override -ne 'y') {
                Write-Host "Deployment aborted. Fix issues and try again." -ForegroundColor Red
                exit 1
            }
        }
        else {
            Write-NexumSuccess "All quality gates passed!"
        }
    }
    else {
        Write-Warning "Lighthouse audit failed. Continuing with caution..."
    }
}

# --- 3. VISUAL QA: HUMAN CHECK ---
Write-NexumStep "Phase 3: Visual QA (Human Confirmation)"
Write-Host "Before deploying, confirm you have checked:" -ForegroundColor Yellow
Write-Host "1. Mobile Responsiveness" -ForegroundColor Gray
Write-Host "2. Dark Mode Compliance" -ForegroundColor Gray
Write-Host "3. Console Errors (F12)" -ForegroundColor Gray

$qa = Read-Host "ready to ship? (y/n)"
if ($qa -ne 'y') { 
    Write-Host "Deploy Aborted." -ForegroundColor Red
    exit 0 
}

# --- 4. OPS: DEPLOYMENT ---
Write-NexumStep "Phase 4: Release to Production (Ops)"
if (Get-Command vercel -ErrorAction SilentlyContinue) {
    vercel --prod
    if ($LASTEXITCODE -eq 0) {
        Write-NexumSuccess "🚀 DEPLOYMENT SUCCESSFUL!"
    }
    else {
        Write-NexumError "Deployment Failed."
    }
}
else {
    Write-NexumError "Vercel CLI not found."
}
