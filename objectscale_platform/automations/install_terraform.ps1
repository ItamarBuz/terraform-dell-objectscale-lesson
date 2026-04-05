# 1. Define Variables
$terraformVersion = "1.14.8" # You can update this to the latest version
$installDir = "C:\terraform"
$zipFile = "$installDir\terraform.zip"
$downloadUrl = "https://releases.hashicorp.com/terraform/$($terraformVersion)/terraform_$($terraformVersion)_windows_amd64.zip"

# 2. Create the Installation Directory
if (!(Test-Path $installDir)) {
    Write-Host "Creating directory: $installDir" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $installDir | Out-Null
}

# 3. Download Terraform
Write-Host "Downloading Terraform v$terraformVersion..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $downloadUrl -OutFile $zipFile

# 4. Extract the Binary
Write-Host "Extracting files..." -ForegroundColor Cyan
Expand-Archive -Path $zipFile -DestinationPath $installDir -Force
Remove-Item -Path $zipFile # Clean up the zip

# 5. Add to System Environment Variables (PATH)
$currentPath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")

if ($currentPath -notlike "*$installDir*") {
    Write-Host "Adding $installDir to System PATH..." -ForegroundColor Cyan
    $newPath = "$currentPath;$installDir"
    [System.Environment]::SetEnvironmentVariable("Path", $newPath, "Machine")
    Write-Host "Terraform installed and added to PATH successfully!" -ForegroundColor Green
} else {
    Write-Host "Terraform directory is already in the PATH." -ForegroundColor Yellow
}

Write-Host "Please restart your terminal to use 'terraform' command." -ForegroundColor Magenta