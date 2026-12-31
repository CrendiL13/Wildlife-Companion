param(
    [ValidateSet('Install','Update','Uninstall')][string]$Action = 'Install',
    [string]$RunnerDir,
    [string]$Package,
    [switch]$CheckOnly
)
$ErrorActionPreference = 'Stop'
$app = 'scripts/phone_kit/apps/wildlife/'
$backend = 'scripts/wildlife_companion.luau'
$disc = 'scripts/wildlife_disc.png'
$shared = @($backend, $disc, 'scripts/wildlife_whistle.wav',
    'scripts/wildlife_summon.wav',
    'scripts/wildlife_stay.wav',
    'scripts/wildlife_attack.wav',
    'scripts/wildlife_dismiss.wav',
    'scripts/wildlife_fetch_bag.wav',
    'scripts/wildlife_drop_bag.wav', 'scripts/wildlife_dart.wav')
$payload = $shared + @('app.json','index.html','app.js','style.css','icon.png' | ForEach-Object { $app + $_ })
$keystone = 'mods/wildlife.companion/'
$receipt = 'wildlife-backups/installed.json'
$mutex = $null
$locked = $false

function Read-ZipPackage($Zip, [string[]]$Names) {
    $entries = @($Zip.Entries | ForEach-Object {
        [pscustomobject]@{ Name=$_.FullName.Replace('\','/'); Entry=$_ }
    })
    $manifests = @($entries | Where-Object { $_.Name -cmatch '^((?i:Wildlife-Companion)-[A-Za-z0-9._-]+/)?mod\.json$' })
    if ($manifests.Count -ne 1) { throw 'ZIP must contain exactly one Wildlife package root.' }
    $prefix = $manifests[0].Name.Substring(0, $manifests[0].Name.Length - 'mod.json'.Length)
    $files = @{}
    foreach ($name in $Names) {
        $matches = @($entries | Where-Object { $_.Name -ceq ($prefix + $name) })
        if ($matches.Count -ne 1 -or $matches[0].Entry.Length -eq 0 -or $matches[0].Entry.Length -gt 4194304) {
            throw "Invalid ZIP entry: $name"
        }
        $stream = $matches[0].Entry.Open()
        $memory = New-Object IO.MemoryStream
        try { $stream.CopyTo($memory); $files[$name] = $memory.ToArray() } finally { $stream.Dispose(); $memory.Dispose() }
    }
    return $files
}

function Read-Package([string]$Path) {
    $files = @{}
    $names = @('mod.json') + $payload
    if (Test-Path -LiteralPath $Path -PathType Container) {
        foreach ($name in $names) { $files[$name] = [IO.File]::ReadAllBytes((Join-Path $Path $name)) }
    } else {
        $zip = [IO.Compression.ZipFile]::OpenRead($Path)
        try { $files = Read-ZipPackage $zip $names } finally { $zip.Dispose() }
    }
    $meta = [Text.Encoding]::UTF8.GetString($files['mod.json']) | ConvertFrom-Json
    if ($meta.id -ne 'wildlife.companion' -or $meta.version -notmatch '^\d+\.\d+\.\d+$' -or $meta.entry -ne ($app + 'app.json')) { throw 'Not a supported Wildlife Companion phone package.' }
    [pscustomobject]@{ Files=$files; Version=[version]$meta.version; Path=$Path }
}

function Find-UpdatePackage([string]$SourceDir, [version]$Installed) {
    if (Test-Path -LiteralPath (Join-Path $SourceDir 'mod.json') -PathType Leaf) {
        $local = Read-Package $SourceDir
        if ($local.Version -gt $Installed) { return $local }
    }
    $selected = $null
    $downloads = Join-Path $HOME 'Downloads'
    foreach ($folder in @($SourceDir, (Split-Path $SourceDir -Parent), $downloads) | Select-Object -Unique) {
        foreach ($zip in Get-ChildItem -LiteralPath $folder -File -Filter 'wildlife-companion-*.zip' -ErrorAction SilentlyContinue) {
            try { $candidate = Read-Package $zip.FullName } catch { continue }
            if ($candidate.Version -gt $Installed -and (!$selected -or $candidate.Version -gt $selected.Version)) { $selected = $candidate }
        }
    }
    return $selected
}

function Has-Kit([string]$Base) {
    foreach ($name in 'plugins/phone-kit.asi','plugins/PhoneKit/phone-kit-host.exe','scripts/phone_kit_runtime.luau','scripts/phone_kit/sdk/phone-kit.js') {
        if (-not (Test-Path -LiteralPath (Join-Path $Base $name) -PathType Leaf)) { return $false }
    }
    return $true
}

function Assert-LocalPath([string]$Relative) {
    $path = $root
    foreach ($part in ($Relative -split '/')) {
        $path = Join-Path $path $part
        $item = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        if ($item -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Refusing redirected path: $path" }
    }
    return $path
}

try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    if (-not $RunnerDir) {
        Add-Type -AssemblyName System.Windows.Forms
        $dialog = New-Object Windows.Forms.FolderBrowserDialog
        try {
            $dialog.Description = 'Select the VODKA or VODKA Continued runner folder'
            if ($dialog.ShowDialog() -ne [Windows.Forms.DialogResult]::OK) { exit 0 }
            $RunnerDir = $dialog.SelectedPath
        } finally { $dialog.Dispose() }
    }
    $root = (Resolve-Path -LiteralPath $RunnerDir).ProviderPath
    foreach ($name in 'vise.ini','vise_core.dll') {
        if (-not (Test-Path -LiteralPath (Join-Path $root $name) -PathType Leaf)) { throw "Invalid runner folder: missing $name" }
    }
    $runnerExecutables = 'vodka.exe','vodka-continued.exe'
    $foundRunner = $runnerExecutables | Where-Object {
        Test-Path -LiteralPath (Join-Path $root $_) -PathType Leaf
    }
    if (-not $foundRunner) { throw 'Invalid runner folder: missing vodka.exe or vodka-continued.exe.' }
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $rootKey = [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($root.TrimEnd('\').ToUpperInvariant()))).Replace('-','') }
    finally { $sha.Dispose() }
    $mutex = New-Object Threading.Mutex($false, "Local\WildlifeCompanion-$rootKey")
    try { $locked = $mutex.WaitOne(0) } catch [Threading.AbandonedMutexException] { $locked = $true }
    if (-not $locked) { throw 'Another Wildlife maintenance operation is running.' }

    $receiptPath = Assert-LocalPath $receipt
    $owned = @()
    $installed = $null
    if (Test-Path -LiteralPath $receiptPath -PathType Leaf) {
        $record = Get-Content -LiteralPath $receiptPath -Raw | ConvertFrom-Json
        if ($record.id -ne 'wildlife.companion' -or $record.version -notmatch '^\d+\.\d+\.\d+$' -or $record.layout -notin 'direct','keystone') { throw 'Invalid install record.' }
        $installed = [version]$record.version
        $owned = if ($record.layout -eq 'direct') { $payload } else { $shared + @($keystone + 'mod.json') + @($payload | Where-Object { $_ -notin $shared } | ForEach-Object { $keystone + $_ }) }
    } else {
        $legacy = Assert-LocalPath $backend
        if (Test-Path -LiteralPath $legacy -PathType Leaf) {
            $header = Get-Content -LiteralPath $legacy -TotalCount 1
            if ($header -match '^-- Wildlife Companion (\d+\.\d+\.\d+) \| .*phone-kit dependency') {
                $installed = [version]$Matches[1]
                $owned = $shared
                $legacyPackage = Assert-LocalPath ($keystone + 'mod.json')
                if (Test-Path -LiteralPath $legacyPackage -PathType Leaf) {
                    $meta = Get-Content -LiteralPath $legacyPackage -Raw | ConvertFrom-Json
                    if ($meta.id -eq 'wildlife.companion') { $owned += $keystone + 'mod.json' }
                }
                foreach ($prefix in '',$keystone) {
                    $manifest = Assert-LocalPath ($prefix + $app + 'app.json')
                    if (Test-Path -LiteralPath $manifest -PathType Leaf) {
                        $tile = Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json
                        if ($tile.label -eq 'Wildlife' -and $tile.entry -eq 'index.html' -and $tile.icon -eq 'icon.png') {
                            $owned += @($payload | Where-Object { $_ -notin $shared } | ForEach-Object { $prefix + $_ })
                        }
                    }
                }
            }
        }
    }

    $writes = @{}
    if ($Action -eq 'Uninstall') {
        if (-not $installed) { Write-Host 'No recognized Wildlife phone installation found.'; exit 0 }
    } else {
        if ($Action -eq 'Update' -and -not $installed) { throw 'Install Wildlife first with INSTALL.bat.' }
        $layout = if (Has-Kit $root) { 'direct' } elseif (Has-Kit (Join-Path $root 'mods/dazacode.phone-kit')) { 'keystone' } else { throw 'Complete Phone-kit installation not found.' }
        if ($Package) {
            $selected = Read-Package (Resolve-Path -LiteralPath $Package).ProviderPath
        } elseif ($Action -eq 'Update') {
            $selected = Find-UpdatePackage $PSScriptRoot $installed
            if (-not $selected) {
                Write-Host "Wildlife $installed is installed. Extract a newer Wildlife ZIP and run UPDATE.bat from that folder."
                exit 0
            }
        } else { $selected = Read-Package $PSScriptRoot }
        if ($installed -and ($selected.Version -lt $installed -or ($Action -eq 'Update' -and $selected.Version -eq $installed))) { throw 'The selected package is not newer than the installed version.' }
        foreach ($name in $payload) {
            $destination = if ($layout -eq 'keystone' -and $name -notin $shared) { $keystone + $name } else { $name }
            $writes[$destination] = $selected.Files[$name]
        }
        if ($layout -eq 'keystone') { $writes[$keystone + 'mod.json'] = $selected.Files['mod.json'] }
        $record = @{id='wildlife.companion'; version=$selected.Version.ToString(); layout=$layout} | ConvertTo-Json -Compress
        $writes[$receipt] = [Text.Encoding]::UTF8.GetBytes($record)
        Write-Host "Package: $($selected.Path) ($($selected.Version)); layout: $layout"
    }

    $paths = @(@($owned) + @($writes.Keys) + @($receipt) | Sort-Object -Unique)
    $targets = @{}
    foreach ($name in $paths) {
        $path = Assert-LocalPath $name
        if (Test-Path -LiteralPath $path) {
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Expected a file: $path" }
            if ($name -ne $receipt -and $name -notin $owned) { throw "Unrecognized existing file: $path" }
        }
        $targets[$name] = $path
    }
    $null = Assert-LocalPath 'scripts/.data/wildlife_companion.json'
    if ($CheckOnly) { Write-Host "$Action check passed. No files changed."; exit 0 }
    if (Get-Process -Name 'vodka-continued','vodka-continued-launcher','vodka','vodka-launcher','game_scarlett_master' -ErrorAction SilentlyContinue) { throw 'Close VODKA and its launcher first.' }

    $backup = Assert-LocalPath ('wildlife-backups/' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff'))
    New-Item -ItemType Directory -Path $backup | Out-Null
    # Save the raw storage file, even when malformed. Never delete or rewrite it.
    $saveRelative = 'scripts/.data/wildlife_companion.json'
    $savePath = Assert-LocalPath $saveRelative
    if (Test-Path -LiteralPath $savePath -PathType Leaf) {
        $snapshot = Join-Path $backup $saveRelative
        New-Item -ItemType Directory -Force -Path (Split-Path $snapshot -Parent) | Out-Null
        Copy-Item -LiteralPath $savePath -Destination $snapshot
        if ((Get-FileHash -LiteralPath $savePath -Algorithm SHA256).Hash -ne (Get-FileHash -LiteralPath $snapshot -Algorithm SHA256).Hash) {
            throw "Save backup verification failed: $backup"
        }
        Write-Host "Wildlife storage snapshot: $snapshot"
    }
    $original = @{}
    foreach ($name in $paths) {
        if (Test-Path -LiteralPath $targets[$name]) {
            $copy = Join-Path $backup $name
            New-Item -ItemType Directory -Force -Path (Split-Path $copy -Parent) | Out-Null
            Copy-Item -LiteralPath $targets[$name] -Destination $copy
            if ((Get-FileHash -LiteralPath $targets[$name] -Algorithm SHA256).Hash -ne (Get-FileHash -LiteralPath $copy -Algorithm SHA256).Hash) {
                throw "Backup verification failed: $name"
            }
            $original[$name] = $copy
        }
    }
    $changed = New-Object 'System.Collections.Generic.List[string]'
    try {
        foreach ($name in @($paths | Where-Object { $_ -ne $receipt }) + @($receipt)) {
            $path = $targets[$name]
            if ($writes.ContainsKey($name)) {
                New-Item -ItemType Directory -Force -Path (Split-Path $path -Parent) | Out-Null
                $changed.Add($name)
                [IO.File]::WriteAllBytes($path, $writes[$name])
                if ([Convert]::ToBase64String([IO.File]::ReadAllBytes($path)) -cne [Convert]::ToBase64String($writes[$name])) {
                    throw "Read-back verification failed: $name"
                }
            } elseif ($original.ContainsKey($name)) {
                $changed.Add($name)
                Remove-Item -LiteralPath $path
            }
        }
    } catch {
        foreach ($name in $changed) {
            try {
                if ($original.ContainsKey($name)) { Copy-Item -LiteralPath $original[$name] -Destination $targets[$name] -Force }
                elseif (Test-Path -LiteralPath $targets[$name]) { Remove-Item -LiteralPath $targets[$name] }
            } catch { Write-Warning "Could not restore $name; backup: $backup" }
        }
        throw
    }
    Write-Host "$Action complete. Backup: $backup. Save data kept."
} catch {
    [Console]::Error.WriteLine($_.Exception.Message)
    exit 1
} finally {
    if ($locked) { $mutex.ReleaseMutex() }
    if ($mutex) { $mutex.Dispose() }
}
