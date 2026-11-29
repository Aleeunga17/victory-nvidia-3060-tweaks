param(
    [string]$GameExe = 'E:\Giochi\GTA6_Xbox\game_scarlett_master.exe',
    [string]$InstallRoot = (Join-Path $env:LOCALAPPDATA 'VIctory-3060'),
    [switch]$SkipSdkFetch
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$base = 'https://raw.githubusercontent.com/Aleeunga17/victory-nvidia-3060-tweaks/master'
$releaseExe = 'https://github.com/Aleeunga17/victory-nvidia-3060-tweaks/releases/latest/download/victory.exe'
$assets = Join-Path $env:TEMP 'victory-nvidia-3060-bootstrap'

New-Item -ItemType Directory -Path $assets -Force | Out-Null

$profiles = @(
    'profiles/templates/camp-all-three-fixes-fg6-dlss.json',
    'profiles/templates/rootview-cache.json',
    'profiles/templates/iabind-cache.json',
    'profiles/templates/tableprefix-cache.json',
    'profiles/templates/tablehash-cache.json'
)

$exitCode = 0
try {
    Write-Output '[bootstrap] Downloading installer and profiles (public GitHub only)...'
    Invoke-WebRequest -Uri "$base/install.ps1" -OutFile (Join-Path $assets 'install.ps1') -UseBasicParsing
    foreach ($relative in $profiles) {
        $name = Split-Path -Leaf $relative
        Invoke-WebRequest -Uri "$base/$relative" -OutFile (Join-Path $assets $name) -UseBasicParsing
    }
    Invoke-WebRequest -Uri $releaseExe -OutFile (Join-Path $assets 'victory.exe') -UseBasicParsing

    $arguments = @(
        '-AssetsRoot', $assets,
        '-GameExe', $GameExe,
        '-InstallRoot', $InstallRoot
    )
    if ($SkipSdkFetch) { $arguments += '-SkipSdkFetch' }

    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $assets 'install.ps1') @arguments
    $exitCode = $LASTEXITCODE
} finally {
    Remove-Item -LiteralPath $assets -Recurse -Force -ErrorAction SilentlyContinue
}

exit $exitCode
