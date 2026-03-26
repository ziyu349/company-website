
Write-Host "--- Checking Development Environment ---" -ForegroundColor Cyan

# 1. Check CMake
try {
    $cmakeVersion = cmake --version | Select-Object -First 1
    Write-Host "✅ CMake found: $cmakeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ CMake not found in PATH." -ForegroundColor Red
}

# 2. Check Visual Studio via vswhere
$vsWherePath = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vsWherePath) {
    $vsInfo = & $vsWherePath -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if ($vsInfo) {
        Write-Host "✅ Visual Studio (C++ components) found at: $vsInfo" -ForegroundColor Green
    } else {
        Write-Host "❌ Visual Studio found, but C++ Desktop Development components might be missing." -ForegroundColor Yellow
    }
} else {
    Write-Host "❌ vswhere.exe not found. Visual Studio might not be installed." -ForegroundColor Red
}

# 3. Check MSVC Compiler (cl.exe)
try {
    # Try to find cl.exe in the current path (if developer command prompt is used)
    $clPath = Get-Command cl.exe -ErrorAction SilentlyContinue
    if ($clPath) {
        Write-Host "✅ MSVC Compiler (cl.exe) found in PATH: $($clPath.Source)" -ForegroundColor Green
    } else {
        Write-Host "ℹ️ MSVC Compiler (cl.exe) not in PATH. This is normal if not using a Developer Command Prompt." -ForegroundColor Gray
    }
} catch {}

# 4. Check Windows SDK
$sdkKey = "HKLM:\SOFTWARE\Microsoft\Microsoft SDKs\Windows\v10.0"
if (Test-Path $sdkKey) {
    $sdkVersion = Get-ItemProperty -Path $sdkKey -Name ProductVersion -ErrorAction SilentlyContinue
    $sdkPath = Get-ItemProperty -Path $sdkKey -Name InstallationFolder -ErrorAction SilentlyContinue
    if ($sdkVersion) {
        Write-Host "✅ Windows 10/11 SDK found: Version $($sdkVersion.ProductVersion) at $($sdkPath.InstallationFolder)" -ForegroundColor Green
    } else {
        Write-Host "❌ Windows SDK entry found in registry but version details are missing." -ForegroundColor Yellow
    }
} else {
    Write-Host "❌ Windows 10/11 SDK not found in registry." -ForegroundColor Red
}

# 5. Check Git
try {
    $gitVersion = git --version
    Write-Host "✅ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ℹ️ Git not found." -ForegroundColor Gray
}

Write-Host "--- Environment Check Complete ---" -ForegroundColor Cyan
