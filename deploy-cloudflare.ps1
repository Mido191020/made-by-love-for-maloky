# Deploy Sorting I Studio to Cloudflare Pages
# Run from PowerShell: .\deploy-cloudflare.ps1
Set-Location $PSScriptRoot
npx --yes wrangler pages deploy . --project-name sorting-i-cie205
