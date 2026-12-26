# Colours this YASB theme from the current Windows wallpaper with matugen.
# FrameWallpaperSync runs it when the wallpaper changes, and the guide's settings and the launcher when a new Material You
# scheme or mode is picked; each passes -Scheme and -Mode, which the theme's settings keep.
# FrameWallpapers passes -Image, the picked wallpaper's preview, to recolour at once instead of waiting the ~6 s
# Wallpaper Engine takes to update Windows' wallpaper (which then recolours again from the real picture).
param([string]$Scheme = 'scheme-smart', [string]$Mode = 'dark', [string]$Image)

$s = $Scheme
$m = $Mode

$wallpaper = if ($Image) { $Image } else { (Get-ItemProperty 'HKCU:\Control Panel\Desktop').WallPaper }
if (-not $wallpaper) { Write-Error 'No wallpaper set'; exit 1 }

# matugen from the PATH, or where `cargo install matugen` puts it
$matugen = (Get-Command matugen -ErrorAction SilentlyContinue).Source
if (-not $matugen) { $matugen = Join-Path $env:USERPROFILE '.cargo\bin\matugen.exe' }
# config.toml names YASB's config folder {yasb}; matugen gets a copy with the real folder
$yasb = Split-Path -Parent $PSScriptRoot
$config = Join-Path $env:TEMP 'yasbelestia-matugen.toml'
[IO.File]::WriteAllText($config, [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'config.toml')).Replace('{yasb}', $yasb.Replace('\', '/')))
& $matugen image $wallpaper -c $config -m $m -t $s --source-color-index 0
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
"$s $m"
