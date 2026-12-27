#Requires -RunAsAdministrator

$REG_BASE = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Virtualization\GuestCommunicationServices"
$SERVICE_GUID_TEMPLATE = "{0:x8}-facb-11e6-bd58-64006a7986d3"

foreach ($port in @(1145141919, 1145141920)) {
    $guid = $SERVICE_GUID_TEMPLATE -f $port
    $path = Join-Path $REG_BASE $guid

    New-Item -Path $path -Force | Out-Null

    New-ItemProperty `
        -Path $path `
        -Name "ElementName" `
        -Value "ssh agent bridge listener" `
        -PropertyType String `
        -Force | Out-Null
}
