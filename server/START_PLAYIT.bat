@echo off
setlocal EnableExtensions
set "GVS_MODE=PLAYIT"
call "%~dp0START_LAN.bat" "--add-plugin=playit\playit-minecraft-plugin-1.1.2.jar"
exit /b %ERRORLEVEL%