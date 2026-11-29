param(
    [Parameter(Mandatory = $true)][string]$Profile,
    [string]$ExpectedSha = 'A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA'
)

$ErrorActionPreference = 'Stop'

function Fail([string]$message) { throw $message }

if (-not (Test-Path -LiteralPath $Profile)) {
    Fail "PROFILE NOT FOUND: $Profile"
}

$cfg = Get-Content -LiteralPath $Profile -Raw | ConvertFrom-Json

if ([string]$cfg.name -notlike 'nvidia-camp-*') {
    Fail 'Profile name must start with nvidia-camp-'
}
if ($ExpectedSha -and [string]$cfg.sha256 -ne $ExpectedSha) {
    Fail "Expected SHA $ExpectedSha, found $($cfg.sha256)"
}

$must = @{
    'VICTORY_TEXTURE_ROOM_PERCENT' = '80'
    'VICTORY_TEXTURE_NO_WAIT'      = '0'
    'VICTORY_FULLSCREEN'           = '1'
    'VICTORY_MENU_DLSS'            = 'performance'
    'VICTORY_MENU_S_RES'           = '540'
    'VICTORY_DRAW_CULL_AUTO'       = '1'
    'VICTORY_ROOT_CONST_CACHE'     = '1'
    'VICTORY_BAKE_DETECT_CACHE'    = '1'
}

foreach ($key in $must.Keys | Sort-Object) {
    $actual = [string]$cfg.env.$key
    if ($actual -ne $must[$key]) {
        Fail "$key must be $($must[$key]), found '$actual'"
    }
}

if ([string]$cfg.dlss -ne 'performance') { Fail 'DLSS must be performance' }
if ([string]$cfg.fgType -ne 'dlss') { Fail 'FG_TYPE must be dlss' }
if ([string]$cfg.framegen -ne '6') { Fail 'FRAMEGEN must be 6 (user override)' }
if ([string]$cfg.console -ne 'series-s') { Fail 'console must be series-s' }
if ([string]$cfg.homeDir -ne 'nvidia-f1-home-watch-large-xmem-1038') {
    Fail 'homeDir does not match the accepted profile'
}

$placeholders = @($cfg.sourceDir, $cfg.env.VICTORY_STREAMLINE_DIR, $cfg.env.VICTORY_FIDELITYFX_DIR) |
    Where-Object { [string]$_ -like '<*>' }
if ($placeholders.Count -gt 0) {
    Write-Output "WARN: $($placeholders.Count) placeholders must be replaced before use"
}

$running = @(Get-CimInstance Win32_Process | Where-Object {
    $_.Name -match '^(victory.*|game_scarlett_master\.exe|GTA VI\.exe)$'
})
if ($running.Count -gt 0) {
    Fail 'Game/victory processes still running: ' + (($running | ForEach-Object { "$($_.Name):$($_.ProcessId)" }) -join ', ')
}

Write-Output "PROFILE OK $($cfg.name)"
Write-Output "ENV OK vars=$(@($cfg.env.PSObject.Properties).Count)"
Write-Output ("SHA OK " + $(if ($ExpectedSha) { $ExpectedSha } else { '(not checked)' }))
Write-Output 'PROCESSES OK'
Write-Output 'PREFLIGHT OK - start only after explicit approval'
