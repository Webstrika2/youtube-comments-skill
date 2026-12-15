# Installs ytcomments.exe for Windows into ..\bin, after checking its SHA-256.
# The expected checksum is written below, so a swapped download is refused.
$ErrorActionPreference = 'Stop'
$Version = '0.2.0'
$Repo = 'Webstrika2/youtube-comments-skill'
$Asset = 'ytcomments-x86_64-pc-windows-msvc.exe'
$Sha256 = '3c19fed040a3a5b6e99ba938070c4b110b45a2d17d4186d3793f0de22ea8cd23'

$dir = Join-Path (Split-Path $PSScriptRoot) 'bin'
New-Item -ItemType Directory -Force $dir | Out-Null
$tmp = Join-Path $dir 'ytcomments.download'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
Invoke-WebRequest -UseBasicParsing "https://github.com/$Repo/releases/download/v$Version/$Asset" -OutFile $tmp
$got = (Get-FileHash $tmp -Algorithm SHA256).Hash.ToLower()
if ($got -ne $Sha256) {
    Remove-Item $tmp
    throw "Checksum mismatch (got $got): refusing to install."
}
Move-Item -Force $tmp (Join-Path $dir 'ytcomments.exe')
& (Join-Path $dir 'ytcomments.exe') --version
