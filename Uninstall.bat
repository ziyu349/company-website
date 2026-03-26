@echo off
:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [Admin] Confirmed. Proceeding with uninstallation...
) else (
    echo [Error] Please run this script as Administrator!
    pause
    exit /b
)

:: Get current directory
set "IME_DIR=%~dp0"
set "DLL_PATH=%IME_DIR%shurufa.dll"

if not exist "%DLL_PATH%" (
    echo [Error] shurufa.dll not found. Using regsvr32 /u may still work if already registered.
)

echo Unregistering Shurufa IME...
:: Unregister COM server and TSF profiles
regsvr32 /u /s "%DLL_PATH%"

if %errorLevel% == 0 (
    echo [Success] Shurufa IME uninstalled successfully.
) else (
    echo [Error] Failed to unregister DLL. errorLevel: %errorLevel%
)

pause
