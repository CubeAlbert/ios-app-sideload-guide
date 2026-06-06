@echo off
setlocal

echo Checking winget...

winget --version >nul 2>&1
if %errorlevel% neq 0 (
    echo winget is not installed or not available on this system.
    echo Please open Microsoft Store manually and search for "Apple Devices" to install.
    echo Microsoft Store link: https://apps.microsoft.com/detail/9np83lwlpz9k
    pause
    exit /b 1
)

winget list --name "Apple Devices" >nul 2>&1
if %errorlevel% equ 0 (
    echo Apple Devices is already installed.
    goto :done
)

echo Installing Apple Devices...
winget install --id 9NP83LWLPZ9K --source msstore --accept-source-agreements --accept-package-agreements

winget list --name "Apple Devices" >nul 2>&1
if %errorlevel% equ 0 (
    echo Apple Devices installed successfully.
) else (
    echo Installation failed. Please try installing manually from Microsoft Store.
    echo Microsoft Store link: https://apps.microsoft.com/detail/9np83lwlpz9k
)

:done

pause
endlocal
