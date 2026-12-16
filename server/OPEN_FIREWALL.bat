@echo off
chcp 65001 >nul
fltmc >nul 2>&1
if errorlevel 1 (
  echo Høyreklikk på filen og velg «Kjør som administrator».
  pause
  exit /b 1
)
netsh advfirewall firewall delete rule name="GVS LAN Minecraft" >nul
netsh advfirewall firewall delete rule name="GVS LAN Voice" >nul
netsh advfirewall firewall add rule name="GVS LAN Minecraft" dir=in action=allow protocol=TCP localport=25565 profile=any
netsh advfirewall firewall add rule name="GVS LAN Voice" dir=in action=allow protocol=UDP localport=24454 profile=any
echo Ferdig: portene 25565 TCP og 24454 UDP er åpne.
pause