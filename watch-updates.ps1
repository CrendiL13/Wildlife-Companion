param([Parameter(Mandatory=$true)][string]$RunnerDir)
$ErrorActionPreference = 'Stop'
$installer = Join-Path $PSScriptRoot 'install.ps1'
$gameProcesses = 'vodka-continued','vodka-continued-launcher','vodka','vodka-launcher','game_scarlett_master'
$arguments = @('-NoProfile','-ExecutionPolicy','Bypass','-File',$installer,'-Action','Update','-RunnerDir',$RunnerDir)
$seen = $null
$folders = @($PSScriptRoot, (Split-Path $PSScriptRoot -Parent), (Join-Path $HOME 'Downloads')) | Select-Object -Unique
Write-Host 'Watching for local Wildlife ZIPs. Close this window to stop. Updates wait until VODKA and its launcher close.'
while ($true) {
    if (-not (Get-Process -Name $gameProcesses -ErrorAction SilentlyContinue)) {
        $snapshot = @(
            foreach ($folder in $folders) {
                Get-ChildItem -LiteralPath $folder -File -Filter 'wildlife-companion-phone-*.zip' -ErrorAction SilentlyContinue |
                    ForEach-Object { '{0}:{1}:{2}' -f $_.FullName,$_.Length,$_.LastWriteTimeUtc.Ticks }
            }
        ) -join "`n"
        if ($snapshot -cne $seen) {
            $seen = $snapshot
            & powershell.exe @arguments
        }
    } else { $seen = $null }
    Start-Sleep -Seconds 5
}
