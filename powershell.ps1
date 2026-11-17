$pnpmDir = "$env:LOCALAPPDATA\pnpm\.tools\pnpm\12.15.0"

Test-Path "$pnpmDir\node_modules\pnpm\install.js"
Get-ChildItem "$pnpmDir\node_modules\pnpm" -Force -ErrorAction SilentlyContinue |
    Select-Object Name, FullName