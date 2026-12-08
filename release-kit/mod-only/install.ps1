# Suzerain Access mod-only installer: finds the Suzerain game folder and copies the mod and the
# speech files into it. BepInEx must already be installed; this package does not contain it.
# Plain console text only, so screen readers read every message.

$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Wait-Close { Read-Host "Press Enter to close" | Out-Null }

function Find-Game {
    $libraries = New-Object System.Collections.Generic.List[string]
    $steam = $null
    try { $steam = (Get-ItemProperty -Path "HKCU:\Software\Valve\Steam" -Name SteamPath -ErrorAction Stop).SteamPath } catch { }
    if ($steam) {
        $steam = $steam -replace '/', '\'
        $libraries.Add($steam)
        $vdf = Join-Path $steam "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) {
            $text = Get-Content -Path $vdf -Raw
            foreach ($m in [regex]::Matches($text, '"path"\s+"([^"]+)"')) {
                $libraries.Add(($m.Groups[1].Value -replace '\\\\', '\'))
            }
        }
    }
    $libraries.Add("C:\Program Files (x86)\Steam")
    $libraries.Add("C:\Program Files\Steam")
    foreach ($lib in $libraries) {
        $game = Join-Path $lib "steamapps\common\Suzerain"
        if (Test-Path (Join-Path $game "GameAssembly.dll")) { return $game }
    }
    return $null
}

Write-Host "Suzerain Access installer, mod-only package."

$plugin = Join-Path $here "BepInEx\plugins\SuzerainAccess.dll"
if (-not (Test-Path $plugin)) {
    Write-Host "BepInEx\plugins\SuzerainAccess.dll is missing next to this installer."
    Write-Host "This almost always means the zip was not extracted. If you ran Install.cmd from inside the zip window, Windows unpacked only that one file, so there is nothing here to copy."
    Write-Host "Extract the whole zip to a real folder, keeping its folders, open that folder, and run Install.cmd there."
    Wait-Close; exit 1
}

if (Get-Process -Name "Suzerain" -ErrorAction SilentlyContinue) {
    Write-Host "Suzerain is running. Close the game, then run Install.cmd again."
    Wait-Close; exit 1
}

$game = Find-Game
if ($game) {
    Write-Host "Found Suzerain in: $game"
} else {
    Write-Host "Suzerain was not found automatically."
    $game = Read-Host "Type or paste the Suzerain game folder, the folder that contains Suzerain.exe, then press Enter"
    $game = $game.Trim().Trim('"')
}

if (-not (Test-Path (Join-Path $game "GameAssembly.dll"))) {
    Write-Host "This folder does not contain Suzerain: $game"
    Wait-Close; exit 1
}

# This package holds the mod only, so BepInEx has to be there already.
if (-not ((Test-Path (Join-Path $game "winhttp.dll")) -and (Test-Path (Join-Path $game "BepInEx")))) {
    Write-Host "BepInEx is not installed in the game folder, and this mod-only package does not contain it."
    Write-Host "Either download SuzerainAccess-complete.zip, which installs everything, or install BepInEx 6 for Unity IL2CPP, Windows x64, first. PLAYER-INSTALL.md next to this installer explains both."
    Wait-Close; exit 1
}

Write-Host "Copying files. Please wait."
$failed = $false
$plugins = Join-Path $game "BepInEx\plugins"
try {
    if (-not (Test-Path $plugins)) { New-Item -ItemType Directory -Force -Path $plugins | Out-Null }
    Copy-Item $plugin $plugins -Force -ErrorAction Stop
    Write-Host "Copied the mod into BepInEx\plugins."
} catch {
    Write-Host "Could not copy SuzerainAccess.dll."
    $failed = $true
}

# The speech files belong next to Suzerain.exe. nvdaControllerClient.dll is not always included.
foreach ($name in @("UniversalSpeech.dll", "JawsBridge32.exe", "nvdaControllerClient.dll")) {
    $source = Join-Path $here $name
    if (-not (Test-Path $source)) { continue }
    try {
        Copy-Item $source $game -Force -ErrorAction Stop
        Write-Host "Copied $name."
    } catch {
        Write-Host "Could not copy $name."
        $failed = $true
    }
}

if ($failed) {
    Write-Host "Copying failed. Right-click Install.cmd and choose Run as administrator, then try again."
    Wait-Close; exit 1
}

# Remove a copy of the mod from older versions, so only one copy exists.
$old = Join-Path $game "BepInEx\plugins\SuzerainAccess\SuzerainAccess.dll"
if (Test-Path $old) { Remove-Item $old -Force -ErrorAction SilentlyContinue }

Write-Host "Done. Suzerain Access is installed."
Write-Host "Now start Suzerain. If this is the first start after a game update, it takes several minutes while BepInEx prepares the game. The game may seem frozen: do not close it."
Write-Host "When it is ready you will hear: Suzerain Access loaded. Press F1 for help."
Wait-Close
