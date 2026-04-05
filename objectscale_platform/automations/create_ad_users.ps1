# 1. Import the AD Module
Import-Module ActiveDirectory

# 2. Define the Users and Password
$users = @("admin_os", "k8s_lead", "ds_manager")
$domain = "demo.local"
$plainPassword = "Password123!" # Change this to a secure temporary password
$securePassword = ConvertTo-SecureString $plainPassword -AsPlainText -Force

# 3. Loop through and create users
foreach ($username in $users) {
    $upn = "$username@$domain"
    
    # Check if user already exists
    $existingUser = Get-ADUser -Filter "SamAccountName -eq '$username'" -ErrorAction SilentlyContinue

    if ($null -eq $existingUser) {
        Write-Host "Creating user: $upn" -ForegroundColor Cyan
        
        New-ADUser -Name $username `
                   -SamAccountName $username `
                   -UserPrincipalName $upn `
                   -AccountPassword $securePassword `
                   -Enabled $true `
                   -PasswordNeverExpires $true `
                   -ChangePasswordAtLogon $false
        
        Write-Host "Successfully created $username." -ForegroundColor Green
    } else {
        Write-Host "User $username already exists. Skipping..." -ForegroundColor Yellow
    }
}