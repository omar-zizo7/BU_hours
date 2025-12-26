# Script to copy images to public folder

$sourceBg = "E:\JavaScript\html\videos\IMG-20240906-WA0014.jpg"
$sourceLogo = "E:\JavaScript\html\videos\Badya-University-Logo-Modified-Beige-PNG.webp"
$destBg = "public\background.jpg"
$destLogo = "public\logo.webp"

Write-Host "Copying images..." -ForegroundColor Yellow

if (Test-Path $sourceBg) {
    Copy-Item $sourceBg -Destination $destBg -Force
    Write-Host "✓ Background image copied successfully!" -ForegroundColor Green
} else {
    Write-Host "✗ Background image not found at: $sourceBg" -ForegroundColor Red
}

if (Test-Path $sourceLogo) {
    Copy-Item $sourceLogo -Destination $destLogo -Force
    Write-Host "✓ Logo copied successfully!" -ForegroundColor Green
} else {
    Write-Host "✗ Logo not found at: $sourceLogo" -ForegroundColor Red
}

Write-Host "`nDone!" -ForegroundColor Cyan

