# Active Directory with PowerShell

```powershell
Import-Module ActiveDirectory

# Users
Get-ADUser -Identity jsmith -Properties *
New-ADUser -Name "Jane Smith" -SamAccountName jsmith -UserPrincipalName jsmith@corp.local `
  -Path "OU=Staff,DC=corp,DC=local" -AccountPassword (Read-Host -AsSecureString) -Enabled $true
Unlock-ADAccount jsmith
Set-ADAccountPassword jsmith -Reset -NewPassword (Read-Host -AsSecureString)
Search-ADAccount -LockedOut
Search-ADAccount -AccountInactive -TimeSpan 90.00:00:00 -UsersOnly

# Groups
New-ADGroup -Name "IT-Admins" -GroupScope Global -Path "OU=Groups,DC=corp,DC=local"
Add-ADGroupMember IT-Admins -Members jsmith
Get-ADGroupMember IT-Admins -Recursive | Select-Object Name

# Bulk create from CSV (Name,Sam,OU)
Import-Csv users.csv | ForEach-Object {
  New-ADUser -Name $_.Name -SamAccountName $_.Sam -Path $_.OU -Enabled $false
}

# Domain controllers and FSMO
Get-ADDomainController -Filter * | Select-Object Name, Site, IPv4Address
netdom query fsmo
Move-ADDirectoryServerOperationMasterRole -Identity DC2 -OperationMasterRole PDCEmulator

# Health
dcdiag /q
repadmin /replsummary
repadmin /showrepl
```
