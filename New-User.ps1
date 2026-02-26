# Purpose: Create a new M365 user account securely
Connect-MgGraph -Scopes "User.ReadWrite.All"

$PasswordProfile = @{
    Password = "InitialPass2026!"
    ForceChangePasswordNextSignIn = $true
}

New-MgUser -DisplayName "Test User" `
           -UserPrincipalName "test.user@yourdomain.com" `
           -MailNickname "testuser" `
           -AccountEnabled $true `
           -PasswordProfile $PasswordProfile

Write-Host "Success: New User Created." -ForegroundColor Green
