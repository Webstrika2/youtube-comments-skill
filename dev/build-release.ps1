# Builds release binaries for Windows, macOS and Linux into dist/, plus SHA256SUMS.
# Run on Windows with rustup and Python. Installs zig (pip ziglang) and cargo-zigbuild if missing.
# Build paths are remapped so no local folder or user name ends up inside the binaries.
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot)
$cross = 'x86_64-unknown-linux-musl', 'aarch64-unknown-linux-musl', 'x86_64-apple-darwin', 'aarch64-apple-darwin'

rustup target add @cross | Out-Null
python -m pip install --user --quiet ziglang
$env:PATH = (python -c "import ziglang, os; print(os.path.dirname(ziglang.__file__))") + ";" + $env:PATH
if (-not (Get-Command cargo-zigbuild -ErrorAction SilentlyContinue)) { cargo install --locked cargo-zigbuild }

$remap = "--remap-path-prefix=$env:USERPROFILE=~ --remap-path-prefix=$((Get-Location).Path)=."
New-Item -ItemType Directory -Force dist | Out-Null

$env:RUSTFLAGS = "$remap -C link-arg=/PDBALTPATH:%_PDB%"
cargo build --release --locked --target x86_64-pc-windows-msvc
if ($LASTEXITCODE) { exit $LASTEXITCODE }
Copy-Item target/x86_64-pc-windows-msvc/release/ytcomments.exe dist/ytcomments-x86_64-pc-windows-msvc.exe

$env:RUSTFLAGS = $remap
foreach ($t in $cross) {
    cargo zigbuild --release --locked --target $t
    if ($LASTEXITCODE) { exit $LASTEXITCODE }
    Copy-Item target/$t/release/ytcomments dist/ytcomments-$t
}

Push-Location dist
Get-ChildItem ytcomments-* | ForEach-Object { "{0}  {1}" -f (Get-FileHash $_.Name -Algorithm SHA256).Hash.ToLower(), $_.Name } |
    Set-Content -Encoding ascii SHA256SUMS
Get-Content SHA256SUMS
Get-ChildItem ytcomments-* | ForEach-Object { "{0,9:N0}  {1}" -f $_.Length, $_.Name }
Pop-Location
