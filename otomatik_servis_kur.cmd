@echo off
chcp 65001 >nul
color 09
mode con: cols=65 lines=32
title SantoDPI Turkey GameSafe - Kurulum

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

:: 1. Kalici klasoru hazirla (C:\GoodbyeDPI)
echo [1/6] Kalici SantoDPI klasoru hazirlaniyor (C:\GoodbyeDPI)...
if not exist "C:\GoodbyeDPI" mkdir "C:\GoodbyeDPI"
copy /y "%~dp0x86_64\goodbyedpi.exe" "C:\GoodbyeDPI\" >nul
copy /y "%~dp0x86_64\WinDivert.dll" "C:\GoodbyeDPI\" >nul
copy /y "%~dp0x86_64\WinDivert64.sys" "C:\GoodbyeDPI\" >nul
copy /y "%~dp0blacklist.txt" "C:\GoodbyeDPI\" >nul

:: 2. Cakisan servisler ve uygulamalar kapatiliyor
echo [2/6] Cakisan servisler ve uygulamalar kapatiliyor...
taskkill /F /IM Discord.exe >nul 2>&1
taskkill /F /IM RobloxPlayerBeta.exe >nul 2>&1
taskkill /F /IM RobloxCrashHandler.exe >nul 2>&1
taskkill /F /IM "Cloudflare WARP.exe" >nul 2>&1
taskkill /F /IM warp-svc.exe >nul 2>&1
taskkill /F /IM warp-plus.exe >nul 2>&1
sc stop "CloudflareWARP" >nul 2>&1

sc stop "GoodbyeDPI" >nul 2>&1
sc delete "GoodbyeDPI" >nul 2>&1
sc stop "WinDivert" >nul 2>&1
sc delete "WinDivert" >nul 2>&1
sc stop "WinDivert14" >nul 2>&1
sc delete "WinDivert14" >nul 2>&1

:: 3. IPv6 zaman asimi kilitlenmesini onle
echo [3/6] IPv6 zaman asimi onleniyor...
powershell -NoProfile -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Disable-NetAdapterBinding -Name $_.Name -ComponentId ms_tcpip6 -ErrorAction SilentlyContinue }"

:: 4. Discord ve Roblox onbellegini temizle
echo [4/6] Discord ve Roblox onbellegi temizleniyor...
powershell -NoProfile -Command ^
    "@('DawnGraphiteCache','DawnWebGPUCache','GPUCache','GPUPersistentCache','GrShaderCache','ShaderCache','Cache','Code Cache') | ForEach-Object { $p = \"$env:APPDATA\discord\$_\" ; if (Test-Path $p) { Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue } }; " ^
    "@(\"$env:LOCALAPPDATA\Roblox\Downloads\", \"$env:LOCALAPPDATA\Roblox\logs\", \"$env:LOCALAPPDATA\Roblox\rbx-storage\", \"$env:LOCALAPPDATA\Roblox\rbx-storage-sc\", \"$env:LOCALAPPDATA\Roblox\tmp-capture-storage\", \"$env:TEMP\Roblox\") | ForEach-Object { if (Test-Path $_) { Remove-Item -Path $_ -Recurse -Force -ErrorAction SilentlyContinue } }"

:: 5. Servisi olustur ve baslat (Quad9 Port 9953 + Blacklist)
echo [5/6] Yeni SantoDPI Turkey Safe servisi kuruluyor ve baslatiliyor...
sc create "GoodbyeDPI" binPath= "\"C:\GoodbyeDPI\goodbyedpi.exe\" -5 --blacklist \"C:\GoodbyeDPI\blacklist.txt\" --dns-addr 9.9.9.9 --dns-port 9953" start= auto
sc description "GoodbyeDPI" "SantoDPI Turkey - (Safe)."
sc start "GoodbyeDPI"

:: 6. DNS onbellegini sifirla
echo [6/6] Ag ve DNS onbellegi sifirlaniyor...
ipconfig /flushdns >nul 2>&1

echo.
echo =========================================================
echo   KURULUM BASARIYLA TAMAMLANDI!
echo.
echo   * Ag cakismalari engellendi.
echo   * Discord ve Roblox onbellegi tertemiz sifirlandi.
echo   * Quad9 (Port 9953) sayesinde ISS port 53 DNS engeli asildi.
echo   * Sadece Blacklist filtresi sayesinde bazi siteler ve bankacilik siteleri ASLA etkilenmeyecek.
echo   * Bilgisayari her actiginizda otomatik calisacaktir.
echo =========================================================
echo.
pause
