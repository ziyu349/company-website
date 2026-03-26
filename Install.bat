@echo off
:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [Admin] Confirmed. Proceeding with installation...
) else (
    echo [Error] Please run this script as Administrator!
    pause
    exit /b
)

:: Get current directory
set "IME_DIR=%~dp0"
set "DLL_PATH=%IME_DIR%shurufa.dll"

if not exist "%DLL_PATH%" (
    echo [Error] shurufa.dll not found in this directory!
    echo Please build the project first.
    pause
    exit /b
)

echo Registering Shurufa IME...
:: Register COM server and TSF profiles
regsvr32 /s "%DLL_PATH%"

if %errorLevel% == 0 (
    echo [Success] Shurufa IME installed successfully!
    echo.
    echo Next steps:
    echo 1. Go to Windows Settings - Language - Preferred languages.
    echo 2. Click on Chinese (Simplified) - Options.
    echo 3. Add 'Shurufa IME' if it's not already there.
) else (
    echo [Error] Failed to register DLL. errorLevel: %errorLevel%
)

pause
