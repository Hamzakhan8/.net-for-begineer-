@echo off
echo Checking for .NET SDK...

REM Try common .NET installation paths
set "DOTNET_PATH="
if exist "C:\Program Files\dotnet\dotnet.exe" set "DOTNET_PATH=C:\Program Files\dotnet"
if exist "C:\Program Files (x86)\dotnet\dotnet.exe" set "DOTNET_PATH=C:\Program Files (x86)\dotnet"
if exist "%USERPROFILE%\.dotnet\dotnet.exe" set "DOTNET_PATH=%USERPROFILE%\.dotnet"

if not "%DOTNET_PATH%"=="" (
    set "PATH=%DOTNET_PATH%;%PATH%"
    echo Found .NET SDK at: %DOTNET_PATH%
) else (
    dotnet --version >nul 2>&1
    if %errorlevel% neq 0 (
        echo.
        echo ERROR: .NET SDK is not installed or not in PATH
        echo.
        echo Please install .NET 8.0 SDK from:
        echo https://dotnet.microsoft.com/download
        echo.
        echo After installation, restart your terminal and try again.
        pause
        exit /b 1
    )
)

echo .NET SDK found!
echo.
echo Restoring dependencies...
dotnet restore

if %errorlevel% neq 0 (
    echo Failed to restore dependencies
    pause
    exit /b 1
)

echo.
echo Starting the application...
echo.
echo The application will be available at:
echo   - https://localhost:5001
echo   - http://localhost:5000
echo.
echo Press Ctrl+C to stop the server
echo.
dotnet run
