@echo off
setlocal

:: Create build directory if it doesn't exist
if not exist "build" (
    mkdir build
)

cd build

echo.
echo [Step 1] Configuring project with CMake...
cmake ..
if %errorLevel% neq 0 (
    echo [Error] CMake configuration failed. 
    echo Please make sure CMake and Visual Studio C++ components are installed.
    pause
    exit /b %errorLevel%
)

echo.
echo [Step 2] Building Shurufa IME (Release mode)...
cmake --build . --config Release
if %errorLevel% neq 0 (
    echo [Error] Build failed.
    pause
    exit /b %errorLevel%
)

echo.
echo [Step 3] Copying DLL to root directory...
copy /Y "Release\shurufa.dll" "..\shurufa.dll"
if %errorLevel% neq 0 (
    echo [Error] Failed to copy DLL. Check if Release\shurufa.dll exists.
    pause
    exit /b %errorLevel%
)

echo.
echo =========================================
echo [Success] Build complete! 
echo Now you can run 'Install.bat' as Administrator.
echo =========================================
pause
