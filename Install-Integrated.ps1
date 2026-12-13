param([switch]$Uninstall, [switch]$DryRun)

$ErrorActionPreference = 'Stop'
$installDir = Join-Path $env:LOCALAPPDATA 'DroverPhoenix'
$launcher = Join-Path $installDir 'drover-launcher.exe'
$backupFile = Join-Path $installDir 'drover-integrated-backup.json'
$previousDir = Join-Path $installDir 'drover-integrated-previous'
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$watchRunName = 'PhoenixDroverWatch'
$watchRunValue = '"' + $launcher + '" --watch --quiet'
$assets = @('drover-launcher.exe', 'drover.dll', 'drover-packet.bin')

function Stop-InstalledLauncher {
    Get-Process -Name drover-launcher -ErrorAction SilentlyContinue |
        Where-Object { $_.Path -ieq $launcher } |
        ForEach-Object {
            Stop-Process -InputObject $_ -ErrorAction Stop
            if (-not $_.WaitForExit(5000)) { throw 'The Drover launcher did not exit.' }
        }
}

if ($Uninstall) {
    if ((-not $DryRun) -and
        (Get-Process Discord,DiscordCanary,DiscordPTB,DiscordDevelopment -ErrorAction SilentlyContinue)) {
        throw 'Close Discord completely before uninstalling.'
    }
    if (-not (Test-Path -LiteralPath $backupFile)) {
        Write-Host 'No integrated shortcut backup was found.'
        exit 0
    }
    $backup = Get-Content -LiteralPath $backupFile -Raw | ConvertFrom-Json
    if (-not $DryRun) { Stop-InstalledLauncher }
    $shell = New-Object -ComObject WScript.Shell
    foreach ($entry in @($backup.shortcuts)) {
        if (-not (Test-Path -LiteralPath $entry.path)) { continue }
        $link = $shell.CreateShortcut($entry.path)
        if ($link.TargetPath -ine $launcher) { continue }
        if ($DryRun) { Write-Host "Would restore $($entry.path)"; continue }
        $link.TargetPath = $entry.target
        $link.Arguments = $entry.arguments
        $link.WorkingDirectory = $entry.workingDirectory
        $link.IconLocation = $entry.iconLocation
        $link.Save()
        Write-Host "Restored $($entry.path)"
    }
    if ($null -ne $backup.run) {
        $current = (Get-ItemProperty -LiteralPath $runKey -Name $backup.run.name -ErrorAction SilentlyContinue).($backup.run.name)
        if ($current -match [regex]::Escape($launcher)) {
            if ($DryRun) { Write-Host "Would restore startup entry $($backup.run.name)" }
            else { Set-ItemProperty -LiteralPath $runKey -Name $backup.run.name -Value $backup.run.value }
        }
    }
    $watchCurrent = (Get-ItemProperty -LiteralPath $runKey -Name $watchRunName -ErrorAction SilentlyContinue).$watchRunName
    if ($watchCurrent -eq $watchRunValue) {
        if ($DryRun) { Write-Host 'Would remove Phoenix watcher startup entry' }
        elseif ($null -ne $backup.watchRun) {
            Set-ItemProperty -LiteralPath $runKey -Name $watchRunName -Value $backup.watchRun
        } else {
            Remove-ItemProperty -LiteralPath $runKey -Name $watchRunName
        }
    }
    if (-not $DryRun) {
        foreach ($name in @($assets + 'drover.ini')) {
            $original = Join-Path $previousDir $name
            $installed = Join-Path $installDir $name
            if (Test-Path -LiteralPath $original) {
                Copy-Item -LiteralPath $original -Destination $installed -Force
                Remove-Item -LiteralPath $original
            } elseif (Test-Path -LiteralPath $installed) {
                Remove-Item -LiteralPath $installed
            }
        }
        if (Test-Path -LiteralPath $previousDir) { Remove-Item -LiteralPath $previousDir }
        Remove-Item -LiteralPath $backupFile
    }
    exit 0
}

foreach ($name in $assets) {
    if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot $name) -PathType Leaf)) {
        throw "Missing $name next to installer. Extract the complete ZIP first."
    }
}

$integratedLaunchers = @()
foreach ($channel in @('Discord', 'DiscordCanary', 'DiscordPTB', 'DiscordDevelopment')) {
    $base = Join-Path $env:LOCALAPPDATA $channel
    if (-not (Test-Path -LiteralPath $base -PathType Container)) { continue }
    $phoenixDirs = @(Get-ChildItem -LiteralPath $base -Directory -Filter 'phoenix-*' -ErrorAction SilentlyContinue)
    if ($phoenixDirs.Count -eq 0) { continue }
    $rootExe = Join-Path $base ($channel + '.exe')
    if (Test-Path -LiteralPath $rootExe -PathType Leaf) { $integratedLaunchers += $rootExe }
}
if ($integratedLaunchers.Count -eq 0) { throw 'An integrated Discord Phoenix installation was not found.' }

$runningDiscord = Get-Process Discord,DiscordCanary,DiscordPTB,DiscordDevelopment -ErrorAction SilentlyContinue
if ((-not $DryRun) -and $runningDiscord) {
    throw 'Close Discord completely before installing or updating Drover.'
}

$backup = if (Test-Path -LiteralPath $backupFile) {
    Get-Content -LiteralPath $backupFile -Raw | ConvertFrom-Json
} else {
    [pscustomobject]@{ shortcuts = @(); run = $null }
}
if ($backup.PSObject.Properties.Name -notcontains 'watchRun') {
    $existingWatchRun = (Get-ItemProperty -LiteralPath $runKey -Name $watchRunName -ErrorAction SilentlyContinue).$watchRunName
    $backup | Add-Member -NotePropertyName watchRun -NotePropertyValue $existingWatchRun
}
$roots = @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('StartMenu'))
$shell = New-Object -ComObject WScript.Shell
$changed = 0

if (-not $DryRun) {
    Stop-InstalledLauncher
    New-Item -ItemType Directory -Path $installDir -Force | Out-Null
    if (-not (Test-Path -LiteralPath $backupFile)) {
        foreach ($name in @($assets + 'drover.ini')) {
            $installed = Join-Path $installDir $name
            if (Test-Path -LiteralPath $installed) {
                New-Item -ItemType Directory -Path $previousDir -Force | Out-Null
                Copy-Item -LiteralPath $installed -Destination (Join-Path $previousDir $name) -Force
            }
        }
    }
    foreach ($name in $assets) {
        $sourceFile = Join-Path $PSScriptRoot $name
        $installedFile = Join-Path $installDir $name
        if ((Test-Path -LiteralPath $installedFile) -and
            ((Get-FileHash -LiteralPath $sourceFile -Algorithm SHA256).Hash -eq
             (Get-FileHash -LiteralPath $installedFile -Algorithm SHA256).Hash)) {
            continue
        }
        if (($name -eq 'drover.dll') -and
            (Get-Process Discord,DiscordCanary,DiscordPTB,DiscordDevelopment -ErrorAction SilentlyContinue)) {
            throw 'Close Discord completely before replacing drover.dll.'
        }
        Copy-Item -LiteralPath $sourceFile -Destination $installedFile -Force
    }
    if (-not (Test-Path -LiteralPath (Join-Path $installDir 'drover.ini'))) {
        [IO.File]::WriteAllText((Join-Path $installDir 'drover.ini'), "[drover]`r`nproxy = `r`n", [Text.Encoding]::ASCII)
    }
}

foreach ($root in $roots) {
    if (-not (Test-Path -LiteralPath $root -PathType Container)) { continue }
    foreach ($file in Get-ChildItem -LiteralPath $root -Recurse -File -Filter '*.lnk' -ErrorAction SilentlyContinue) {
        $link = $shell.CreateShortcut($file.FullName)
        if ($link.TargetPath -notin $integratedLaunchers) { continue }
        if ($DryRun) { Write-Host "Would retarget $($file.FullName)"; $changed++; continue }
        $backup.shortcuts += [pscustomobject]@{
            path = $file.FullName
            target = $link.TargetPath
            arguments = $link.Arguments
            workingDirectory = $link.WorkingDirectory
            iconLocation = $link.IconLocation
        }
        $link.TargetPath = $launcher
        $link.Arguments = ''
        $link.WorkingDirectory = $installDir
        $link.Save()
        Write-Host "Retargeted $($file.FullName)"
        $changed++
    }
}

# A shortcut without an explicit icon inherits the launcher's red Drover icon.
# Keep Discord's icon while retaining the original shortcut metadata for uninstall.
if (-not $DryRun) {
    foreach ($entry in @($backup.shortcuts)) {
        if (-not (Test-Path -LiteralPath $entry.path -PathType Leaf)) { continue }
        $link = $shell.CreateShortcut($entry.path)
        if ($link.TargetPath -ine $launcher) { continue }
        if ($link.IconLocation -notmatch '^\s*(,0)?\s*$') { continue }
        $icon = Join-Path (Split-Path -Parent $entry.target) 'app.ico'
        if (-not (Test-Path -LiteralPath $icon -PathType Leaf)) { $icon = $entry.target }
        if (-not (Test-Path -LiteralPath $icon -PathType Leaf)) { continue }
        $link.IconLocation = "$icon,0"
        $link.Save()
        Write-Host "Restored Discord icon for $($entry.path)"
    }
}

foreach ($channel in @('Discord', 'DiscordCanary', 'DiscordPTB', 'DiscordDevelopment')) {
    $current = (Get-ItemProperty -LiteralPath $runKey -Name $channel -ErrorAction SilentlyContinue).$channel
    if (-not $current) { continue }
    $rootExe = Join-Path (Join-Path $env:LOCALAPPDATA $channel) ($channel + '.exe')
    if (($rootExe -notin $integratedLaunchers) -or
        ($current -notmatch [regex]::Escape($rootExe))) { continue }
    if ($DryRun) { Write-Host "Would retarget startup entry $channel"; continue }
    $backup.run = [pscustomobject]@{ name = $channel; value = $current }
    Set-ItemProperty -LiteralPath $runKey -Name $channel -Value ('"' + $launcher + '" --quiet')
    Write-Host "Retargeted startup entry $channel"
    break
}

if (-not $DryRun) {
    New-ItemProperty -LiteralPath $runKey -Name $watchRunName -Value $watchRunValue -PropertyType String -Force | Out-Null
    $backup | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $backupFile -Encoding UTF8
    Start-Process -FilePath $launcher -ArgumentList @('--watch', '--quiet') -WorkingDirectory $installDir -WindowStyle Hidden
}
if ($changed -eq 0) { Write-Host 'No integrated Discord shortcuts needed changing.' }
Write-Host 'Close Discord completely, then open it from its usual shortcut to load Drover.'
