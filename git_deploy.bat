@echo off
echo ========================================
echo  Git Deploy Script - my-pwa
echo ========================================

:: Configura identita' git
git config --global user.email "miskturik@gmail.com"
git config --global user.name "miskturik-ctrl"

:: Rimuove repo git esistente se presente
if exist ".git" (
    echo Removing existing .git folder...
    rd /s /q .git
)

:: Inizializza repo
git init
git add .
git commit -m "first commit"
git branch -M main

:: Collega al remote (ignora errore se esiste gia')
git remote add origin https://github.com/miskturik-ctrl/my-pwa.git 2>nul

:: Push
git push -u origin main --force

echo.
echo Done! Check GitHub Actions at:
echo https://github.com/miskturik-ctrl/my-pwa/actions
echo.
pause
