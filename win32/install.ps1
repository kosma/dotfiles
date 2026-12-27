$ErrorActionPreference = 'Stop'

try {
    winget install -e --source winget --id GnuPG.Gpg4win
    if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) {
        throw "winget failed with exit code $LASTEXITCODE"
    }

    $startup = [Environment]::GetFolderPath('Startup')
    $ws = New-Object -ComObject WScript.Shell

    $s = $ws.CreateShortcut("$startup\GPG Agent.lnk")
    $s.TargetPath = (Get-Command gpgconf.exe).Source
    $s.Arguments = '--launch gpg-agent'
    $s.Save()

    $s = $ws.CreateShortcut("$startup\SSH Agent Bridge.lnk")
    $s.TargetPath = "$HOME\.dotfiles\win32\ssh-agent-bridge.exe"
    $s.Save()

    $s = $ws.CreateShortcut("$startup\nCryptAgent.lnk")
    $s.TargetPath = "$HOME\.dotfiles\win32\nCryptAgent.exe"
    $s.Save()

    explorer.exe $startup

    Write-Host "`nSetup completed successfully!" -ForegroundColor Green
}
catch {
    Write-Host "`nERROR: $_" -ForegroundColor Red
}
finally {
    Write-Host "`nPress Enter to exit..."
    Read-Host
}
