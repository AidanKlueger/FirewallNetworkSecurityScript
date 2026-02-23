Write-Host "Security Script for Network Profile and Firewall Standing `n"

$p = Get-NetConnectionProfile | Select-Object Name, NetworkCategory

Write-Host "Network Profile: `n"
foreach($Network in $p){
    Write-Host "Network Name: " $Network.Name
    Write-Host "Network Category: " $Network.NetworkCategory
    Write-Host ""
}

$s = Get-NetFirewallProfile | Select-Object Name, Enabled

Write-Host "Firewall Standing: `n"
foreach($Firewall in $s){
    Write-Host "Firewall Profile: " $Firewall.Name
    Write-Host "Firewall Enabled: " $Firewall.Enabled
    Write-Host ""
}