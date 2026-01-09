@echo off
echo ================================
echo Real-Time Transcription System
echo ================================
echo.

REM Check if GEMINI_API_KEY is set
if "%GEMINI_API_KEY%"=="" (
    echo WARNING: GEMINI_API_KEY environment variable is not set!
    echo Please set it with: set GEMINI_API_KEY=your-api-key-here
    echo.
    set /p GEMINI_API_KEY="Enter your Gemini API key now (or press Enter to skip): "
)

if "%GEMINI_API_KEY%"=="" (
    echo.
    echo ERROR: Cannot start without GEMINI_API_KEY
    echo Get your API key from: https://makersuite.google.com/app/apikey
    pause
    exit /b 1
)

echo Starting backend server...
echo.

cd backend

REM Check if Maven is installed
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven is not installed or not in PATH
    echo Please install Maven from: https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

REM Build and run
echo Building project with Maven...
call mvn clean install -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Maven build failed
    pause
    exit /b 1
)

echo.
echo ================================
echo Backend server starting...
echo ================================
echo.
echo Access the frontend at:
echo   http://localhost:8080/circular-equalizer.html
echo.
echo Or open: ..\circular-equalizer.html
echo.
echo Press Ctrl+C to stop the server
echo ================================
echo.

call mvn spring-boot:run
