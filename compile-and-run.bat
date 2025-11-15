@echo off
setlocal

echo ========================================
echo    Weather App - Simple Compilation
echo ========================================

set JAVAFX_PATH=C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib
set SOURCE_DIR=src
set OUTPUT_DIR=out
set RESOURCES_DIR=resources

echo Checking JavaFX...
if not exist "%JAVAFX_PATH%\javafx.controls.jar" (
    echo ERROR: JavaFX not found at: %JAVAFX_PATH%
    pause
    exit /b 1
)

echo JavaFX found! ✓
echo.

echo Cleaning output directory...
if exist %OUTPUT_DIR% rmdir /s /q %OUTPUT_DIR%
mkdir %OUTPUT_DIR%

echo Compiling Weather App...
javac --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -d %OUTPUT_DIR% %SOURCE_DIR%/weatherapp/*.java

if %errorlevel% neq 0 (
    echo.
    echo COMPILATION FAILED - Checking files...
    dir %SOURCE_DIR%/weatherapp/*.java
    echo.
    pause
    exit /b 1
)

echo Compilation successful! ✓
echo.

echo Copying resources...
if exist %RESOURCES_DIR% (
    xcopy %RESOURCES_DIR% %OUTPUT_DIR%\resources /E /I /Y
    echo Resources copied! ✓
) else (
    echo WARNING: Resources folder not found - creating empty one
    mkdir %OUTPUT_DIR%\resources
)

echo.
echo ========================================
echo    Starting Weather Application...
echo ========================================
java --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -cp "%OUTPUT_DIR%;%OUTPUT_DIR%/resources" weatherapp.Main

echo.
echo Application exited.
pause