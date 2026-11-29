param(
    [Parameter(Mandatory = $true)][string]$Profile,
    [string]$ExpectedSha
)

$ErrorActionPreference = 'Stop'

function Fail([string]$message) { throw $message }

if (-not (Test-Path -LiteralPath $Profile)) {
    Fail "PROFILO MANCANTE: $Profile"
}

$cfg = Get-Content -LiteralPath $Profile -Raw | ConvertFrom-Json

if ([string]$cfg.name -notlike 'nvidia-camp-*') {
    Fail 'Il nome del profilo deve iniziare con nvidia-camp-'
}
if ($ExpectedSha -and [string]$cfg.sha256 -ne $ExpectedSha) {
    Fail "SHA atteso $ExpectedSha, trovato $($cfg.sha256)"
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
        Fail "$key deve essere $($must[$key]), trovato '$actual'"
    }
}

if ([string]$cfg.dlss -ne 'performance') { Fail 'DLSS deve essere performance' }
if ([string]$cfg.fgType -ne 'dlss') { Fail 'FG_TYPE deve essere dlss' }
if ([string]$cfg.framegen -ne '6') { Fail 'FRAMEGEN deve essere 6 (override utente)' }
if ([string]$cfg.console -ne 'series-s') { Fail 'console deve essere series-s' }
if ([string]$cfg.homeDir -ne 'nvidia-f1-home-watch-large-xmem-1038') {
    Fail 'homeDir non consonant con il profilo accettato'
}

$placeholders = @($cfg.sourceDir, $cfg.env.VICTORY_STREAMLINE_DIR, $cfg.env.VICTORY_FIDELITYFX_DIR) |
    Where-Object { [string]$_ -like '<*>' }
if ($placeholders.Count -gt 0) {
    Write-Output "WARN: $($placeholders.Count) segnaposto da sostituire prima dell'uso"
}

$running = @(Get-CimInstance Win32_Process | Where-Object {
    $_.Name -match '^(victory.*|game_scarlett_master\.exe|GTA VI\.exe)$'
})
if ($running.Count -gt 0) {
    Fail 'Processi di gioco/victory ancora attivi: ' + (($running | ForEach-Object { "$($_.Name):$($_.ProcessId)" }) -join ', ')
}

Write-Output "PROFILO OK $($cfg.name)"
Write-Output "ENV OK vars=$(@($cfg.env.PSObject.Properties).Count)"
Write-Output ("SHA OK " + $(if ($ExpectedSha) { $ExpectedSha } else { '(non controllato)' }))
Write-Output 'PROCESSI OK'
Write-Output 'PREFLIGHT OK - avvio solo dopo ok esplicito'
