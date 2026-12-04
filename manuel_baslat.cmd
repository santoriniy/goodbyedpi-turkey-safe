@echo off
chcp 65001 >nul
color 09
mode con: cols=65 lines=25
title SantoDPI Turkey - Manuel Calistirici

:: Yonetici yetkisi kontrolu ve otomatik yetki isteme
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [BILGI] Yonetici yetkisi isteniyor...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo =========================================================
echo               SantoDPI TURKIYE SAFE
echo                       ^<3
echo =========================================================
echo.
echo   SantoDPI Turkey - Manuel Mod
echo   Bu pencere acik kaldigi surece koruma aktiftir.
echo =========================================================
echo.

cd /d "%~dp0"
"%~dp0x86_64\goodbyedpi.exe" -5 --blacklist "%~dp0blacklist.txt" --dns-addr 9.9.9.9 --dns-port 9953
pause
