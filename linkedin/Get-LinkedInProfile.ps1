# LinkedIn Profile Scraper Script
# Purpose: Access and save LinkedIn profile content for resume optimization
# Author: Alex (GitHub Copilot)
# Date: August 30, 2025

param(
    [string]$ProfileUrl = "https://www.linkedin.com/in/fabiocorrea",
    [string]$OutputDir = "c:\Development\resume\linkedin",
    [switch]$Verbose
)

# Ensure output directory exists
if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

# Function to log messages
function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMessage = "[$timestamp] [$Level] $Message"
    Write-Host $logMessage
    Add-Content -Path "$OutputDir\linkedin-scraper.log" -Value $logMessage
}

Write-Log "Starting LinkedIn profile scraper for: $ProfileUrl"

try {
    # Method 1: Using Invoke-WebRequest with browser-like headers
    Write-Log "Attempting Method 1: Invoke-WebRequest with browser headers"
    
    $headers = @{
        'User-Agent' = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        'Accept' = 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8'
        'Accept-Language' = 'en-US,en;q=0.5'
        'Accept-Encoding' = 'gzip, deflate, br'
        'Connection' = 'keep-alive'
        'Upgrade-Insecure-Requests' = '1'
    }
    
    $response = Invoke-WebRequest -Uri $ProfileUrl -Headers $headers -TimeoutSec 30
    
    if ($response.StatusCode -eq 200) {
        Write-Log "Successfully retrieved LinkedIn profile content"
        
        # Save raw HTML
        $htmlFile = "$OutputDir\linkedin-profile-raw.html"
        $response.Content | Out-File -FilePath $htmlFile -Encoding UTF8
        Write-Log "Saved raw HTML to: $htmlFile"
        
        # Extract and save text content
        $textContent = $response.ParsedHtml.body.innerText
        $textFile = "$OutputDir\linkedin-profile-text.txt"
        $textContent | Out-File -FilePath $textFile -Encoding UTF8
        Write-Log "Saved text content to: $textFile"
        
        # Try to extract structured data
        $structuredFile = "$OutputDir\linkedin-profile-structured.md"
        Extract-LinkedInData -Content $response.Content -OutputFile $structuredFile
        
    } else {
        Write-Log "Failed to retrieve content. Status Code: $($response.StatusCode)" "ERROR"
    }
    
} catch {
    Write-Log "Method 1 failed: $($_.Exception.Message)" "ERROR"
    
    # Method 2: Using Internet Explorer COM object
    try {
        Write-Log "Attempting Method 2: Internet Explorer COM object"
        
        $ie = New-Object -ComObject InternetExplorer.Application
        $ie.Visible = $false
        $ie.Navigate($ProfileUrl)
        
        # Wait for page to load
        while ($ie.Busy -or $ie.ReadyState -ne 4) {
            Start-Sleep -Milliseconds 100
        }
        
        Start-Sleep -Seconds 3  # Additional wait for dynamic content
        
        $content = $ie.Document.body.innerHTML
        $ie.Quit()
        
        if ($content) {
            Write-Log "Successfully retrieved content using IE COM object"
            
            $htmlFile = "$OutputDir\linkedin-profile-ie.html"
            $content | Out-File -FilePath $htmlFile -Encoding UTF8
            Write-Log "Saved IE content to: $htmlFile"
        }
        
    } catch {
        Write-Log "Method 2 failed: $($_.Exception.Message)" "ERROR"
        
        # Method 3: Using Edge WebDriver (if available)
        try {
            Write-Log "Attempting Method 3: Selenium WebDriver approach"
            
            # Note: This would require Selenium WebDriver to be installed
            # For now, we'll create a placeholder and instructions
            
            $instructionsFile = "$OutputDir\manual-extraction-instructions.md"
            Create-ManualInstructions -OutputFile $instructionsFile
            
        } catch {
            Write-Log "Method 3 failed: $($_.Exception.Message)" "ERROR"
        }
    }
}

# Function to extract structured LinkedIn data
function Extract-LinkedInData {
    param(
        [string]$Content,
        [string]$OutputFile
    )
    
    try {
        Write-Log "Extracting structured data from LinkedIn content"
        
        $structured = @"
# LinkedIn Profile Analysis
Generated: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
Profile URL: $ProfileUrl

## Content Analysis
Raw content length: $($Content.Length) characters

## Extraction Attempts
$(if ($Content -match 'name.*?content="([^"]*)"') { "Name found: $($matches[1])" } else { "Name: Not extracted" })
$(if ($Content -match 'headline.*?content="([^"]*)"') { "Headline found: $($matches[1])" } else { "Headline: Not extracted" })
$(if ($Content -match 'description.*?content="([^"]*)"') { "Description found: $($matches[1])" } else { "Description: Not extracted" })

## Raw Content Preview
```
$($Content.Substring(0, [Math]::Min(1000, $Content.Length)))...
```

## Next Steps
1. Review the raw HTML file for manual extraction
2. Look for JSON-LD structured data
3. Extract specific sections like experience, education, skills
4. Compare with current resume content
"@
        
        $structured | Out-File -FilePath $OutputFile -Encoding UTF8
        Write-Log "Saved structured analysis to: $OutputFile"
        
    } catch {
        Write-Log "Failed to extract structured data: $($_.Exception.Message)" "ERROR"
    }
}

# Function to create manual extraction instructions
function Create-ManualInstructions {
    param([string]$OutputFile)
    
    $instructions = @"
# Manual LinkedIn Profile Extraction Instructions

## Automated Extraction Failed
The automated methods were unable to retrieve your LinkedIn profile content.
This is likely due to LinkedIn's anti-bot protection measures.

## Manual Alternative Steps

### Option 1: Browser Developer Tools
1. Open your LinkedIn profile in a browser
2. Press F12 to open Developer Tools
3. Go to the Network tab
4. Refresh the page
5. Right-click on the main document request
6. Select "Copy Response" and save to a text file

### Option 2: Browser "Save As"
1. Open your LinkedIn profile in a browser
2. Right-click and select "Save page as..."
3. Save as "Complete Web Page" format
4. Copy the saved files to this linkedin/ directory

### Option 3: Manual Copy/Paste
Copy and paste these sections from your LinkedIn profile:

#### Profile Header
- Name and headline
- Current position
- Location
- Contact information

#### About Section
- Professional summary
- Key skills and expertise

#### Experience Section
- Current role details
- Recent positions and achievements
- Key responsibilities and results

#### Education Section
- Degrees and certifications
- Recent learning and development

#### Skills & Endorsements
- Top skills
- Recent endorsements

#### Recent Activity
- Recent posts and articles
- Professional updates
- Thought leadership content

## File Naming Convention
Save extracted content as:
- linkedin-profile-manual.html (if using browser save)
- linkedin-about-section.txt
- linkedin-experience-section.txt
- linkedin-recent-posts.txt
- etc.

## Next Steps
Once you have the content saved, Alex can:
1. Analyze LinkedIn vs resume consistency
2. Suggest optimizations for both platforms
3. Identify missing elements in either
4. Create unified professional messaging strategy
"@
    
    $instructions | Out-File -FilePath $OutputFile -Encoding UTF8
    Write-Log "Created manual extraction instructions: $OutputFile"
}

Write-Log "LinkedIn profile scraper completed. Check the linkedin/ directory for results."

# Summary report
Write-Host "`n=== LinkedIn Profile Scraper Summary ===" -ForegroundColor Green
Write-Host "Profile URL: $ProfileUrl" -ForegroundColor Yellow
Write-Host "Output Directory: $OutputDir" -ForegroundColor Yellow
Write-Host "Files created:" -ForegroundColor Yellow
Get-ChildItem $OutputDir | ForEach-Object { Write-Host "  - $($_.Name)" -ForegroundColor Cyan }
Write-Host "`nCheck the log file for detailed execution information." -ForegroundColor Green
