param(
    [Parameter(Mandatory=$true)][string]$Server,
    [string]$Relay = $Server
)
$ErrorActionPreference = 'Stop'
$checks = @(
    @{ HostName = $Server; Port = 21115; Service = 'HBBS NAT' },
    @{ HostName = $Server; Port = 21116; Service = 'HBBS ID' },
    @{ HostName = $Relay; Port = 21117; Service = 'HBBR Relay' }
)
$results = foreach ($check in $checks) {
    $reachable = $false
    try {
        $reachable = Test-NetConnection -ComputerName $check.HostName -Port $check.Port -InformationLevel Quiet -WarningAction SilentlyContinue
    } catch {
        Write-Warning $_.Exception.Message
    }
    [pscustomobject]@{
        Service = $check.Service
        Server = $check.HostName
        Port = $check.Port
        TCP = [bool]$reachable
    }
}
$results | Format-Table -AutoSize
Write-Host 'TCP only: UDP 21116, server key and authenticated sessions require separate validation.'
if ($results | Where-Object { -not $_.TCP }) { exit 1 }
exit 0
