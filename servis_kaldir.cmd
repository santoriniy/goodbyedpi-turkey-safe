@echo off
chcp 65001 >nul
color 09
mode con: cols=65 lines=25
title SantoDPI Turkey Safe - Kaldirma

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
echo   SantoDPI Turkey Safe - Kaldirma Araci
echo =========================================================
echo.

echo [1/3] SantoDPI servisi durduruluyor ve siliniyor...
sc stop "GoodbyeDPI" >nul 2>&1
sc delete "GoodbyeDPI" >nul 2>&1
sc stop "WinDivert" >nul 2>&1
sc delete "WinDivert" >nul 2>&1
sc stop "WinDivert14" >nul 2>&1
sc delete "WinDivert14" >nul 2>&1

echo [2/3] Ag ayarlari ve IPv6 varsayilana donduruluyor...
powershell -NoProfile -Command "Get-NetAdapter | ForEach-Object { Enable-NetAdapterBinding -Name $_.Name -ComponentId ms_tcpip6 -ErrorAction SilentlyContinue ; Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ResetServerAddresses -ErrorAction SilentlyContinue }"

echo [3/3] DNS onbellegi temizleniyor...
ipconfig /flushdns >nul 2>&1

echo.
echo =========================================================
echo   SantoDPI servisi tamamen kaldirildi ve
echo   ag ayarlari orijinal varsayilana donduruldu.
echo =========================================================
echo.
pause
