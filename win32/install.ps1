$ErrorActionPreference = 'Stop'

try {
    # Install Gpg4win (ignore "already installed" exit code)
    winget install -e --source winget --id GnuPG.Gpg4win
    if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) {
        throw "winget failed with exit code $LASTEXITCODE"
    }

    # Startup folder
    $startup = [Environment]::GetFolderPath('Startup')
    $ws = New-Object -ComObject WScript.Shell

    # GPG Agent shortcut
    $s = $ws.CreateShortcut("$startup\GPG Agent.lnk")
    $s.TargetPath = (Get-Command gpgconf.exe).Source
    $s.Arguments = '--launch gpg-agent'
    $s.Save()

    # SSH Agent Bridge shortcut
    $s = $ws.CreateShortcut("$startup\SSH Agent Bridge.lnk")
    $s.TargetPath = "$HOME\.dotfiles\win32\ssh-agent-bridge.exe"
    $s.Save()

    # nCryptAgent shortcut
    $s = $ws.CreateShortcut("$startup\nCryptAgent.lnk")
    $s.TargetPath = "$HOME\.dotfiles\win32\nCryptAgent.exe"
    $s.Save()

    # GPG Agent configuration
    $gnupg = "$env:APPDATA\gnupg"
    New-Item -ItemType Directory -Force -Path $gnupg | Out-Null

    @'
enable-ssh-support
enable-putty-support

default-cache-ttl 600
max-cache-ttl 600
'@ | Set-Content -Path "$gnupg\gpg-agent.conf" -Encoding ASCII

    # Open Startup folder
    explorer.exe $startup

    # Install Hyper-V ports
    Start-Process powershell.exe -Verb RunAs -Wait -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSScriptRoot\hyperv_register.ps1`""

    Write-Host "`nSetup completed successfully!" -ForegroundColor Green
}
catch {
    Write-Host "`nERROR: $_" -ForegroundColor Red
}
finally {
    Write-Host "`nPress Enter to exit..."
    Read-Host
}
