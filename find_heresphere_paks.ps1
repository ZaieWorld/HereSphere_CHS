param(
    [string]$ScriptDirectory = $PSScriptRoot
)

$ErrorActionPreference = 'SilentlyContinue'
$steamRoots = [System.Collections.Generic.List[string]]::new()

foreach ($key in @(
    'HKCU:\Software\Valve\Steam',
    'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam',
    'HKLM:\SOFTWARE\Valve\Steam'
)) {
    $value = (Get-ItemProperty -Path $key -Name SteamPath).SteamPath
    if ($value) { $steamRoots.Add(($value -replace '/', '\')) }
}

foreach ($value in @(
    (Join-Path $env:ProgramFiles 'Steam'),
    (Join-Path ${env:ProgramFiles(x86)} 'Steam'),
    (Join-Path $env:LOCALAPPDATA 'Steam'),
    (Join-Path $ScriptDirectory 'Steam')
)) {
    if ($value) { $steamRoots.Add($value) }
}

$libraries = [System.Collections.Generic.List[string]]::new()
foreach ($root in ($steamRoots | Select-Object -Unique)) {
    if (Test-Path -LiteralPath $root) { $libraries.Add($root) }
    $vdf = Join-Path $root 'steamapps\libraryfolders.vdf'
    if (Test-Path -LiteralPath $vdf) {
        $raw = Get-Content -LiteralPath $vdf -Raw
        foreach ($match in [regex]::Matches($raw, '(?m)^\s*"path"\s*"([^"]+)"')) {
            $libraries.Add(($match.Groups[1].Value -replace '\\', '\'))
        }
    }
}

$gameLayouts = @(
    'steamapps\common\HereSphere\HereSphere\Content\Paks',
    'steamapps\common\HereSphere Demo\HereSphere\Content\Paks',
    'steamapps\common\HereSphere Demo\Content\Paks'
)
foreach ($library in ($libraries | Select-Object -Unique)) {
    foreach ($layout in $gameLayouts) {
        $candidate = Join-Path $library $layout
        if (Test-Path -LiteralPath $candidate -PathType Container) {
            Write-Output ([System.IO.Path]::GetFullPath($candidate))
            exit 0
        }
    }
}

# Portable layouts: alongside the script, or with the script already in Paks.
foreach ($relative in @('HereSphere\Content\Paks', 'Content\Paks')) {
    $candidate = Join-Path $ScriptDirectory $relative
    if (Test-Path -LiteralPath $candidate -PathType Container) {
        Write-Output ([System.IO.Path]::GetFullPath($candidate))
        exit 0
    }
}
if ((Split-Path -Leaf $ScriptDirectory) -ieq 'Paks') {
    Write-Output ([System.IO.Path]::GetFullPath($ScriptDirectory))
    exit 0
}
exit 1
