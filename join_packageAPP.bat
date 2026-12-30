@echo off
setlocal
cd /d "%~dp0"
if exist "packageAPP.7z" del /f /q "packageAPP.7z"
copy /b "packageAPP.7z.001"+"packageAPP.7z.002"+"packageAPP.7z.003"+"packageAPP.7z.004"+"packageAPP.7z.005" "packageAPP.7z"
if errorlevel 1 (
    echo Join failed.
    pause
    exit /b 1
)
echo packageAPP.7z joined successfully.
pause
endlocal
