@echo off
setlocal
cd /d "%~dp0\bin\API\EXE"
RookAPI.app.exe
if errorlevel 1 echo Rook exited with an error.
echo.
pause
