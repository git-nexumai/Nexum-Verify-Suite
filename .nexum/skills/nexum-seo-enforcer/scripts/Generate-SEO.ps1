<#
.SYNOPSIS
    NexumAI SEO Enforcer - Automatic SEO Infrastructure Generator
    
.DESCRIPTION
    Generates robots.txt and sitemap.xml automatically for SEO compliance.
    Part of the Nexum v2.2 Pro Enhancement Suite.
#>

param(
    [string]$Domain = ""
)

function Write-NexumSEO { param($txt) Write-Host "  [SEO] $txt" -ForegroundColor Cyan }

Write-Host "`n[SEO ENFORCER] Scanning project..." -ForegroundColor Magenta

# 1. Generate robots.txt if missing
if (-not (Test-Path "robots.txt")) {
    Write-NexumSEO "Generating robots.txt..."
    
    $robotsTxt = @"
User-agent: *
Allow: /

Sitemap: https://$Domain/sitemap.xml
"@
    
    Set-Content "robots.txt" -Value $robotsTxt -Encoding UTF8
    Write-Host "     Created robots.txt" -ForegroundColor Green
}
else {
    Write-NexumSEO "robots.txt already exists (skipping)"
}

# 2. Generate sitemap.xml if missing
if (-not (Test-Path "sitemap.xml")) {
    Write-NexumSEO "Generating sitemap.xml..."
    
    # Find all HTML files (excluding DASHBOARD and .nexum)
    $htmlFiles = Get-ChildItem -Path . -Filter "*.html" -Recurse | 
    Where-Object { 
        $_.Name -ne "DASHBOARD.html" -and 
        $_.FullName -notlike "*\.nexum\*" -and 
        $_.FullName -notlike "*\node_modules\*"
    }
    
    $urls = @()
    foreach ($file in $htmlFiles) {
        $relativePath = $file.FullName.Replace($PWD.Path, "").Replace("\", "/").TrimStart("/")
        $priority = if ($file.Name -eq "index.html") { "1.0" } else { "0.8" }
        
        $urls += @"
  <url>
    <loc>https://$Domain/$relativePath</loc>
    <lastmod>$(Get-Date -Format "yyyy-MM-dd")</lastmod>
    <changefreq>weekly</changefreq>
    <priority>$priority</priority>
  </url>
"@
    }
    
    $sitemapXml = @"
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
$($urls -join "`n")
</urlset>
"@
    
    Set-Content "sitemap.xml" -Value $sitemapXml -Encoding UTF8
    Write-Host "     Created sitemap.xml ($($htmlFiles.Count) pages)" -ForegroundColor Green
}
else {
    Write-NexumSEO "sitemap.xml already exists (skipping)"
}

# 3. Verify meta tags in index.html
if (Test-Path "index.html") {
    Write-NexumSEO "Checking meta tags in index.html..."
    $indexContent = Get-Content "index.html" -Raw
    
    $warnings = @()
    if ($indexContent -notmatch '<title>.*?</title>') { $warnings += "Missing <title> tag" }
    if ($indexContent -notmatch 'name="description"') { $warnings += "Missing meta description" }
    if ($indexContent -notmatch 'name="viewport"') { $warnings += "Missing viewport meta tag" }
    if ($indexContent -notmatch 'property="og:') { $warnings += "Missing Open Graph tags" }
    
    if ($warnings.Count -gt 0) {
        Write-Host "     [WARNINGS]" -ForegroundColor Yellow
        foreach ($warn in $warnings) {
            Write-Host "       - $warn" -ForegroundColor Yellow
        }
    }
    else {
        Write-Host "     All essential meta tags present" -ForegroundColor Green
    }
}

# 4. Check for favicon
$hasFavicon = (Test-Path "favicon.ico") -or 
(Test-Path "*.png" | Where-Object { $_.Name -match "favicon|icon" }) -or
((Get-Content "index.html" -Raw -ErrorAction SilentlyContinue) -match 'rel="icon"')

if ($hasFavicon) {
    Write-Host "     Favicon detected" -ForegroundColor Green
}
else {
    Write-Host "     [WARNING] No favicon detected" -ForegroundColor Yellow
}

Write-Host "`n[SEO ENFORCER] Scan complete." -ForegroundColor Magenta
