<#
.SYNOPSIS
    NexumAI Hyper-Init Script
    Automates: Folder Creation -> Nexum Scaffolding -> Git Init -> GitHub Repo -> Vercel Link

.DESCRIPTION
    "Resultados increíbles, errores mínimos, velocidad máxima"
    This script is the entry point for the "Hyper-Drive" automation. 
    It takes a project name and sets up the entire CI/CD pipeline in < 60 seconds.

.EXAMPLE
    .\Start-NexumProject.ps1 -ProjectName "Dental-Landing-Pro" -Private
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectName,

    [switch]$Private,
    
    [switch]$NoDeploy,
    
    [string]$AnalyticsID # Optional: Google Analytics Measurement ID (G-XXXXXX)
)

# --- 0. HELPER FUNCTIONS ---
function Write-NexumStep { param($txt) Write-Host "`n➤ $txt" -ForegroundColor Cyan }
function Write-NexumSuccess { param($txt) Write-Host "✅ $txt" -ForegroundColor Green }
function Write-NexumError { param($txt) Write-Host "❌ $txt" -ForegroundColor Red }

# --- 1. ENVIRONMENT CHECK ---
Write-Host "🚀 INICIANDO NEXUM HYPER-DRIVE..." -ForegroundColor Magenta

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-NexumError "GitHub CLI (gh) not found. Please install checks."
    exit 1
}

if (-not (Get-Command vercel -ErrorAction SilentlyContinue)) {
    Write-NexumError "Vercel CLI not found. Running 'npm i -g vercel'..."
    npm i -g vercel
}

# --- 2. LOCAL SCAFFOLDING ---
Write-NexumStep "Creating Project Architecture: $ProjectName"

# Create Directory
$TargetDir = Join-Path (Get-Location) $ProjectName
if (Test-Path $TargetDir) {
    Write-Warning "Directory $ProjectName already exists. Using existing directory."
}
else {
    New-Item -ItemType Directory -Path $TargetDir | Out-Null
    Write-NexumSuccess "Created directory: $TargetDir"
}

# Copy Nexum Brain (The .nexum folder)
$SourceNexum = ".nexum" 
$DestNexum = Join-Path $TargetDir ".nexum"

if (Test-Path $SourceNexum) {
    Copy-Item -Path $SourceNexum -Destination $DestNexum -Recurse -Force
    Write-NexumSuccess "Injected Nexum Brain (.nexum/)"
    
    # Backup .cursorrules inside .nexum for self-healing
    if (Test-Path ".cursorrules") {
        Copy-Item ".cursorrules" -Destination (Join-Path $DestNexum ".cursorrules") -Force
        Write-Host "   -> .cursorrules backed up to brain." -ForegroundColor Gray
    }
}
else {
    Write-Warning "⚠️ Could not find source .nexum folder to copy. Project will start without Pre-Installed Brain."
}

# Copy Root Critical Files
foreach ($file in @("setup_nexum_architecture.ps1", "setup_nexum_architecture.sh", ".cursorrules")) {
    if (Test-Path $file) {
        Copy-Item -Path $file -Destination $TargetDir -Force
        Write-NexumSuccess "Cloned Root File: $file"
    }
}

# Enter Directory
Push-Location $TargetDir

# Create Basic Files (if empty)
if (-not (Test-Path "package.json")) {
    npm init -y | Out-Null
    Write-NexumSuccess "Initialized npm (package.json)"
}
if (-not (Test-Path "index.html")) {
    Set-Content "index.html" "<h1>$ProjectName - Powered by NexumAI</h1>"
    Write-NexumSuccess "Created placeholder index.html"
}
if (-not (Test-Path ".gitignore")) {
    Set-Content ".gitignore" "node_modules/`n.env`n.DS_Store`n.nexum/secrets/`nDASHBOARD.html"
    Write-NexumSuccess "Created .gitignore"
}

# --- NEXUM v2.2: Google Analytics Integration ---
$gaId = $AnalyticsID

# If not provided via parameter, ask interactively
if (-not $gaId) {
    $addAnalytics = Read-Host "Add Google Analytics tracking? (y/N)"
    if ($addAnalytics -eq 'y') {
        $gaId = Read-Host "Enter GA Measurement ID (e.g., G-XXXXXXXXXX)"
    }
}

if ($gaId) {
    $gaSnippet = @"
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=$gaId"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', '$gaId');
</script>
"@
    $indexContent = Get-Content "index.html" -Raw
    $indexContent = $indexContent -replace "</head>", "$gaSnippet`n</head>"
    if ($indexContent -notmatch "</head>") {
        # No head tag, add full HTML structure
        $indexContent = @"
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$ProjectName</title>
    $gaSnippet
</head>
<body>
    $indexContent
</body>
</html>
"@
    }
    Set-Content "index.html" -Value $indexContent
    Write-NexumSuccess "Google Analytics integrated ($gaId)"
}

# --- 3. GIT AUTOMATION ---
Write-NexumStep "Initializing Git & GitHub..."

git init | Out-Null
git add .
git commit -m "Nexum Genesis: Project Init" | Out-Null

# GitHub Repo Create
$Visibility = if ($Private) { "--private" } else { "--public" }

# Check if auth status is valid
gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Warning "⚠️ Not authenticated to GitHub CLI. Running 'gh auth login'..."
    gh auth login
}

Write-Host "Creating GitHub Repository '$ProjectName' ($Visibility)..." -ForegroundColor Yellow
try {
    # Attempt creation. --source=. uses current folder. --push pushes immediately.
    gh repo create "$ProjectName" $Visibility --source=. --description "Generated by NexumAI Hyper-Drive" --push
    Write-NexumSuccess "GitHub Repository Created & Pushed!"
}
catch {
    Write-NexumError "Failed to create GitHub Repo. Manual check required."
    $_
}

# --- 4. VERCEL DEPLOYMENT ---
if (-not $NoDeploy) {
    Write-NexumStep "Linking to Vercel (CI/CD)..."
    
    # Check Vercel Auth
    # 'vercel whoami' returns username if logged in
    vercel whoami 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "⚠️ Not authenticated to Vercel. Please login now:"
        vercel login
    }

    # Project Add (Link)
    # We use --yes to skip confirmation prompts where possible
    # We try to link the repo we just created
    
    Write-Host "Connecting GitHub Repo to Vercel..." -ForegroundColor Yellow
    
    # Using 'vercel git connect' needs an existing Vercel Project ID usually? 
    # Actually 'vercel link' or just 'vercel' creates it.
    # The PRO way: 'vercel link --yes' creates local link. 
    # To connect Git, we usually do it via dashboard or 'vercel git connect'.
    # Let's try the direct 'vercel' command to deploy first, which creates the project.
    
    vercel --prod --yes
    
    Write-NexumSuccess "Initial Deployment Triggered!"
    Write-Host "To finalize Git hooks (Auto-Deploy), run 'vercel git connect' in this folder." -ForegroundColor Gray
}

# --- 5. GENERATE CONTROL CENTER DASHBOARD ---
Write-NexumStep "Generating Control Center Dashboard..."

$templatePath = Join-Path $PSScriptRoot "..\templates\DASHBOARD.html"
if (Test-Path $templatePath) {
    $dashboardContent = Get-Content $templatePath -Raw
    
    # Replace placeholders (we'll update URLs after deployment)
    $dashboardContent = $dashboardContent -replace "{{PROJECT_NAME}}", $ProjectName
    $dashboardContent = $dashboardContent -replace "{{GITHUB_URL}}", "https://github.com/git-nexumai/$ProjectName"
    $dashboardContent = $dashboardContent -replace "{{CREATED_DATE}}", (Get-Date -Format "yyyy-MM-dd")
    $dashboardContent = $dashboardContent -replace "{{LAST_DEPLOY_DATE}}", "Not deployed yet"
    $dashboardContent = $dashboardContent -replace "{{DEPLOYMENT_STATUS}}", "Pending"
    $dashboardContent = $dashboardContent -replace "{{FRAMEWORK}}", "Static HTML"
    $dashboardContent = $dashboardContent -replace "{{VERCEL_DASHBOARD_URL}}", "https://vercel.com/dashboard"
    $dashboardContent = $dashboardContent -replace "{{PRODUCTION_URL}}", "Pending deployment"
    $dashboardContent = $dashboardContent -replace "{{NOTEBOOKLM_URL}}", "https://notebooklm.google.com"
    
    Set-Content "DASHBOARD.html" -Value $dashboardContent -Encoding UTF8
    Write-NexumSuccess "Control Center created: DASHBOARD.html"
}

Write-Host "`n🎉 PROJECT READY: $ProjectName" -ForegroundColor Green
Write-Host "Path: $TargetDir" -ForegroundColor Gray
Write-Host "Open DASHBOARD.html in browser for quick access to all resources!" -ForegroundColor Cyan
Pop-Location
