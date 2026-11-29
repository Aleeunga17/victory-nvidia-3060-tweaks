param(
    [string]$AssetsRoot = (Join-Path $PSScriptRoot 'profiles\templates'),
    [string]$EmbeddedExe = (Join-Path $AssetsRoot 'victory.exe'),
    [string]$GameExe = 'E:\Giochi\GTA6_Xbox\game_scarlett_master.exe',
    [string]$InstallRoot = (Join-Path $env:LOCALAPPDATA 'VIctory-3060'),
    [string]$ExpectedSha = 'A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA',
    [switch]$UseReleaseExe,
    [switch]$SkipSdkFetch,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

function Fail([string]$message) { throw $message }
function Info([string]$message) { Write-Output "[install] $message" }

if (-not $env:LOCALAPPDATA) { Fail 'LOCALAPPDATA is not set.' }
if (-not (Test-Path -LiteralPath $GameExe -PathType Leaf)) {
    Fail "Game executable not found: $GameExe. Pass -GameExe with your own path."
}

$releaseExeUrl = 'https://github.com/Aleeunga17/victory-nvidia-3060-tweaks/releases/latest/download/victory.exe'
$nvidiaDir = Join-Path $env:LOCALAPPDATA 'victory\nvidia-sdk\Streamline\bin\x64'
$fidelityDir = Join-Path $env:LOCALAPPDATA 'victory\amd-fidelityfx'

New-Item -ItemType Directory -Path $InstallRoot -Force | Out-Null
foreach ($sub in @('bin', 'profiles', 'home', 'cache', 'data', 'logs')) {
    New-Item -ItemType Directory -Path (Join-Path $InstallRoot $sub) -Force | Out-Null
}

$targetExe = Join-Path $InstallRoot 'bin\victory.exe'
$sourceExe = $null

if ($UseReleaseExe -or -not (Test-Path -LiteralPath $EmbeddedExe -PathType Leaf)) {
    $sourceExe = Join-Path $InstallRoot 'bin\victory.download.exe'
    Info "Downloading victory.exe from the latest release..."
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $releaseExeUrl -OutFile $sourceExe -UseBasicParsing
} else {
    $sourceExe = $EmbeddedExe
    Info 'Using the embedded victory.exe (no download needed).'
}

$sha = (Get-FileHash -LiteralPath $sourceExe -Algorithm SHA256).Hash
if ($sha -ne $ExpectedSha) {
    Fail "SHA-256 mismatch. Expected $ExpectedSha, found $sha."
}
Info "SHA-256 OK: $sha"

Copy-Item -LiteralPath $sourceExe -Destination $targetExe -Force
if ($sourceExe -ne $targetExe -and (Split-Path -Parent $sourceExe) -eq (Join-Path $InstallRoot 'bin')) {
    Remove-Item -LiteralPath $sourceExe -Force -ErrorAction SilentlyContinue
}

$templates = @(Get-ChildItem -LiteralPath $AssetsRoot -Filter '*.json' -File)
if ($templates.Count -eq 0) { Fail "No profile templates found in $AssetsRoot" }

foreach ($template in $templates) {
    $cfg = Get-Content -LiteralPath $template.FullName -Raw | ConvertFrom-Json
    $cfg.binary = 'victory.exe'
    $cfg.sha256 = $ExpectedSha
    $cfg.sourceDir = $InstallRoot
    $cfg.env.'VICTORY_STREAMLINE_DIR' = $nvidiaDir
    $cfg.env.'VICTORY_FIDELITYFX_DIR' = $fidelityDir
    $json = $cfg | ConvertTo-Json -Depth 10
    $destination = Join-Path $InstallRoot (Join-Path 'profiles' $template.Name)
    [IO.File]::WriteAllText($destination, $json, (New-Object System.Text.UTF8Encoding($false)))
}
Info "Installed $($templates.Count) profile templates."

$gameDir = Split-Path -Parent $GameExe
$gameEscaped = $GameExe.Replace("'", "''")
$toml = @"
[paths]
game_dir = '$($gameDir.Replace("'", "''"))'
cache_dir = '$((Join-Path $InstallRoot 'cache').Replace("'", "''"))'
data_dir = '$((Join-Path $InstallRoot 'data').Replace("'", "''"))'
test_titles = []
"@
[IO.File]::WriteAllText((Join-Path $InstallRoot 'victory.toml'), $toml, (New-Object System.Text.UTF8Encoding($false)))

$play = @'
param([string]$Profile = 'camp-all-three-fixes-fg6-dlss.json')

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$profilePath = Join-Path $root (Join-Path 'profiles' $Profile)
if (-not (Test-Path -LiteralPath $profilePath)) { $profilePath = $Profile }
if (-not (Test-Path -LiteralPath $profilePath)) { throw "Profile not found: $Profile" }

$cfg = Get-Content -LiteralPath $profilePath -Raw | ConvertFrom-Json
$env:VICTORY_CONFIG = Join-Path $root 'victory.toml'
$env:VICTORY_HOME = Join-Path $root $cfg.homeDir
$env:VICTORY_CACHE_DIR = Join-Path $root $cfg.cacheDir
$env:VICTORY_DATA_DIR = Join-Path $root $cfg.dataDir

$game = '__GAMEEXE__'
if (-not (Test-Path -LiteralPath $game)) { throw "Game executable not found: $game" }

$extra = @()
foreach ($p in $cfg.env.PSObject.Properties) {
    $value = [string]$p.Value
    if ($value -like '<*>') { throw "Unreplaced placeholder in $($p.Name)" }
    if ($value -eq '') { continue }
    $extra += '--set'
    $extra += "$($p.Name)=$value"
}

$victory = Join-Path $root (Join-Path 'bin' 'victory.exe')
& $victory play $game --series-s --res $cfg.res --dlss $cfg.dlss --framegen ([string]$cfg.framegen) --fg-type $cfg.fgType --fps ([string]$cfg.env.VICTORY_MENU_FPS) @extra
exit $LASTEXITCODE
'@
$play = $play.Replace('__GAMEEXE__', $gameEscaped)
[IO.File]::WriteAllText((Join-Path $InstallRoot 'play.ps1'), $play, (New-Object System.Text.UTF8Encoding($false)))
Info 'Created play.ps1 (the game is NOT started automatically).'

if (-not $SkipSdkFetch) {
    foreach ($command in @('get-dlss', 'get-mfg')) {
        Info "Running victory $command (public NVIDIA/GitHub files)..."
        try {
            & $targetExe $command
            if ($LASTEXITCODE -ne 0) { Info "victory $command exited with $LASTEXITCODE; continuing." }
        } catch {
            Info "victory $command failed: $($_.Exception.Message); continuing."
        }
    }
} else {
    Info 'Skipping SDK fetch (-SkipSdkFetch).'
}

Info "Install complete: $InstallRoot"
Info 'Start only after explicit approval:'
Info "  powershell -NoProfile -ExecutionPolicy Bypass -File ""$InstallRoot\play.ps1"""
Info 'Discord: https://discord.gg/E6YvGBYxSn'
