@echo off
echo ================================
echo System Verification
echo ================================
echo.

REM Check Java
echo [1/4] Checking Java...
java -version 2>&1 | findstr "version" >nul
if %ERRORLEVEL% EQU 0 (
    echo ✓ Java is installed
    java -version 2>&1 | findstr "version"
) else (
    echo ✗ Java is NOT installed
    echo   Download from: https://adoptium.net/
)
echo.

REM Check Maven
echo [2/4] Checking Maven...
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✓ Maven is installed
    mvn -version 2>&1 | findstr "Apache Maven"
) else (
    echo ✗ Maven is NOT installed
    echo   Download from: https://maven.apache.org/download.cgi
)
echo.

REM Check API Key
echo [3/4] Checking Gemini API Key...
if "%GEMINI_API_KEY%"=="" (
    echo ✗ GEMINI_API_KEY is NOT set
    echo   Set with: set GEMINI_API_KEY=your-api-key
    echo   Get key from: https://makersuite.google.com/app/apikey
) else (
    echo ✓ GEMINI_API_KEY is set
    echo   Key: %GEMINI_API_KEY:~0,10%...
)
echo.

REM Check Project Structure
echo [4/4] Checking Project Structure...
if exist "backend\pom.xml" (
    echo ✓ Backend project found
) else (
    echo ✗ Backend project NOT found
)

if exist "circular-equalizer.html" (
    echo ✓ Frontend HTML found
) else (
    echo ✗ Frontend HTML NOT found
)

if exist "backend\src\main\resources\static\index.html" (
    echo ✓ Static resources configured
) else (
    echo ✗ Static resources NOT found
)
echo.

echo ================================
echo.

if "%GEMINI_API_KEY%"=="" (
    echo ⚠ WARNING: Set GEMINI_API_KEY before running
    echo.
) else (
    where mvn >nul 2>nul
    if %ERRORLEVEL% EQU 0 (
        java -version 2>&1 | findstr "version" >nul
        if %ERRORLEVEL% EQU 0 (
            echo ✓ System is ready!
            echo   Run: start.bat
            echo.
        )
    )
)

pause
