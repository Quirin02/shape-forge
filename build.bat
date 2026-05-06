@echo off
REM Builds the itch.io upload zip from index.html
REM Usage: build.bat
REM Output: dist\shape-forge.zip

if not exist "index.html" (
  echo Error: index.html not found. Run from the project root.
  exit /b 1
)

if not exist "dist" mkdir dist
copy /Y "index.html" "dist\index.html" >nul

if exist "dist\shape-forge.zip" del "dist\shape-forge.zip"

powershell -NoProfile -Command "Compress-Archive -Path 'dist\index.html' -DestinationPath 'dist\shape-forge.zip' -Force"

echo Built: dist\shape-forge.zip
echo Upload this file to your itch.io project edit page.
