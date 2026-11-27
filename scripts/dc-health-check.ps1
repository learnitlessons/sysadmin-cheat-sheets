# Read-only quick health summary for the domain controllers (run as a domain admin on a DC or an RSAT machine).
Import-Module ActiveDirectory
Get-ADDomainController -Filter * | ForEach-Object {
    $dc = $_.HostName
    $ping = Test-Connection $dc -Count 1 -Quiet
    $svc  = Get-Service -ComputerName $dc -Name NTDS,DNS,Netlogon,KDC -ErrorAction SilentlyContinue |
            Where-Object Status -ne 'Running' | ForEach-Object Name
    [pscustomobject]@{ DC = $dc; Site = $_.Site; Ping = $ping; StoppedServices = ($svc -join ',') }
} | Format-Table -AutoSize
repadmin /replsummary
