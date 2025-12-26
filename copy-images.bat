@echo off
echo Copying images to public folder...

if exist "E:\JavaScript\html\videos\IMG-20240906-WA0014.jpg" (
    copy "E:\JavaScript\html\videos\IMG-20240906-WA0014.jpg" "public\background.jpg"
    echo Background image copied successfully!
) else (
    echo Background image not found at: E:\JavaScript\html\videos\IMG-20240906-WA0014.jpg
)

if exist "E:\JavaScript\html\videos\Badya-University-Logo-Modified-Beige-PNG.webp" (
    copy "E:\JavaScript\html\videos\Badya-University-Logo-Modified-Beige-PNG.webp" "public\logo.webp"
    echo Logo copied successfully!
) else (
    echo Logo not found at: E:\JavaScript\html\videos\Badya-University-Logo-Modified-Beige-PNG.webp
)

pause

