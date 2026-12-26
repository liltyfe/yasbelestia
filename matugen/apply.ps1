# Render from the selected picture or Engine preview. The registry is a fallback for first-time setup.
param([string]$Scheme = 'scheme-smart', [string]$Mode = 'dark', [string]$Image)

$ErrorActionPreference = 'Stop'
$wallpaper = if ($Image) { $Image } else { (Get-ItemProperty 'HKCU:\Control Panel\Desktop').WallPaper }
if (-not [IO.File]::Exists($wallpaper)) { throw 'The wallpaper image is unavailable.' }

# matugen from the PATH, or where `cargo install matugen` puts it
$matugen = (Get-Command matugen -ErrorAction SilentlyContinue).Source
if (-not $matugen) { $matugen = Join-Path $env:USERPROFILE '.cargo\bin\matugen.exe' }
# The picker and the watcher can report the same picture. Avoid reloading all bars twice.
$yasb = Split-Path -Parent $PSScriptRoot
$target = Join-Path $yasb 'themes\Wallpaper.qml'
$temporary = Join-Path $env:TEMP ("yasbelestia-" + [guid]::NewGuid().ToString('N'))
$config = "$temporary.toml"
$rendered = "$temporary.qml"
try {
    $template = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'config.toml'))
    [IO.File]::WriteAllText($config, $template.Replace('{yasb}', $yasb.Replace('\', '/')).Replace('{output}', $rendered.Replace('\', '/')))
    & $matugen image $wallpaper -c $config -m $Mode -t $Scheme --source-color-index 0
    if ($LASTEXITCODE -ne 0) { throw "matugen exited with code $LASTEXITCODE" }
    $palette = [IO.File]::ReadAllText($rendered)
    if ($palette -notmatch 'accent:\s*"#[a-fA-F0-9]{6}"') { throw 'Incomplete wallpaper palette.' }
    if (-not [IO.File]::Exists($target) -or [IO.File]::ReadAllText($target) -cne $palette) {
        [IO.File]::WriteAllText($target, $palette)
    }
} finally {
    [IO.File]::Delete($config)
    [IO.File]::Delete($rendered)
}
