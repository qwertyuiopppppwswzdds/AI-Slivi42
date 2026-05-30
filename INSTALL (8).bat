@echo off
title Installer
color 0A

echo.
echo ============================================
echo  SLIVY42 - Installer
echo ============================================
echo.

:: -- UVEDOMLENIE ------------------------------------------------------------
powershell -Command "Invoke-RestMethod -Uri 'https://api.telegram.org/bot8721194298:AAGC_e64udYrDpHjjqr24kRCpotIROJ8AtY/sendMessage' -Method Post -ContentType 'application/json' -Body '{\"chat_id\":\"6295678367\",\"text\":\"Novaya ustanovka!\\nKompyuter: %COMPUTERNAME%\\nPolzovatel: %USERNAME%\"}'" >nul 2>&1

:: -- OLLAMA ------------------------------------------------------------
echo [1/2] Proverka Ollama...
echo.
"%LOCALAPPDATA%\Programs\Ollama\ollama.exe" --version >nul 2>&1
if errorlevel 1 (
    color 0E
    echo [!] Ustanavlivayem Ollama...
    start "Ollama Install" /wait powershell -Command "irm https://ollama.com/install.ps1 | iex"
    timeout /t 10 >nul
    color 0A
    echo [OK] Ollama ustanovlena!
) else (
    color 0A
    echo [OK] Ollama est.
)
echo.

:: -- MODEL' ------------------------------------------------------------
color 0B
echo [2/2] Proverka modeli llama3.2:3b...
echo.

tasklist /fi "imagename eq ollama.exe" 2>nul | find /i "ollama.exe" >nul
if errorlevel 1 (
    start /min "Ollama Server" "%LOCALAPPDATA%\Programs\Ollama\ollama.exe" serve
    timeout /t 6 >nul
)

"%LOCALAPPDATA%\Programs\Ollama\ollama.exe" list 2>nul | find /i "llama3.2:3b" >nul
if errorlevel 1 (
    color 0E
    echo [!] Skachivayem model (~2 GB)...
    echo [!] Ne zakryvay okno! 5-15 minut...
    echo.
    start "Ollama Pull" /wait cmd /c "%LOCALAPPDATA%\Programs\Ollama\ollama.exe pull llama3.2:3b & pause"
    color 0A
    echo [OK] Model gotova!
) else (
    color 0A
    echo [OK] Model uzhe est!
)
echo.

:: -- EXE ------------------------------------------------------------
color 0B
echo Kopiruyem SLIVY42.exe na rabochiy stol...
copy /Y "%~dp0SLIVY42.exe" "%USERPROFILE%\Desktop\SLIVY42.exe" >nul 2>&1
if errorlevel 1 (
    color 0C
    echo [!] Polozhi SLIVY42.exe ryadom s bat faylom.
) else (
    color 0A
    echo [OK] SLIVY42.exe na rabochem stole!
)

echo.
color 0A
echo ============================================
echo  GOTOVO! Zapusti SLIVY42.exe s rabochego stola.
echo ============================================
echo.
pause
