@echo off
setlocal
title Archief ophalen

cd /d "%~dp0"

echo.
echo ============================
echo    Archief ophalen
echo ============================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo Git is niet gevonden.
    pause
    exit /b 1
)

echo Wijzigingen van GitHub ophalen...
git pull --rebase --autostash origin v5
if errorlevel 1 goto :error

set "CONFLICT="
for /f "delims=" %%A in ('git ls-files -u') do set "CONFLICT=1"
if defined CONFLICT goto :conflict

echo.
echo Klaar. Je notities in Obsidian zijn bijgewerkt.
timeout /t 4 >nul
exit /b 0

:conflict
echo.
echo Dezelfde notitie is op twee plekken aangepast.
echo Je eigen versie is bewaard. Publiceer nog niet en vraag eerst om hulp.
pause
exit /b 1

:error
git rebase --abort >nul 2>&1
echo.
echo Ophalen is mislukt. Controleer je internetverbinding
echo en de meldingen hierboven. Er is niets gewijzigd.
pause
exit /b 1
