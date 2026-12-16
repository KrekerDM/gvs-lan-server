@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"
if not defined GVS_MODE set "GVS_MODE=LAN"
title GVS LAN server - %GVS_MODE%
set "JAVA_EXE=%~dp0runtime\bin\java.exe"
if not exist "%JAVA_EXE%" (
  echo Mappen runtime med Java mangler. Kopier hele servermappen.
  pause
  exit /b 1
)
if not exist "paper.jar" (
  echo Filen paper.jar mangler. Kopier hele servermappen.
  pause
  exit /b 1
)
"%JAVA_EXE%" -version >nul 2>&1
if errorlevel 1 (
  echo Java starter ikke. Legg servermappen i en sti uten æ, ø og å,
  echo for eksempel C:\GVS_LAN, og start denne filen på nytt.
  pause
  exit /b 1
)
if not defined GVS_HEAP for /f %%m in ('powershell -NoProfile -Command "$g=[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB); if($g -ge 30){'12G'}elseif($g -ge 15){'6G'}else{'3G'}"') do set "GVS_HEAP=%%m"
if not defined GVS_HEAP set "GVS_HEAP=6G"
echo.
echo  Minne for serveren: %GVS_HEAP%
echo  Adresse for spillerne i dette nettet:
for /f %%i in ('powershell -NoProfile -Command "Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notmatch '127\.|169\.254\.' -and $_.InterfaceAlias -notmatch 'vEthernet|VirtualBox|VMware' } | ForEach-Object IPAddress"') do echo     %%i
echo.
echo  Slå av serveren: skriv stop og trykk Enter.
echo.
"%JAVA_EXE%" -Xms%GVS_HEAP% -Xmx%GVS_HEAP% -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1 -Duser.language=en -Duser.country=US -Dusing.aikars.flags=https://mcflags.emc.gs -Daikars.new.flags=true %GVS_JAVA% -jar paper.jar --nogui %*
set "GVS_EXIT=%ERRORLEVEL%"
echo.
echo  Serveren er slått av.
if not defined GVS_NOPAUSE pause
exit /b %GVS_EXIT%