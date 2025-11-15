@echo off
setlocal

echo ========================================
echo    Weather App - Simple Version
echo ========================================

set JAVAFX_PATH=C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib

echo Cleaning...
if exist out rmdir /s /q out
mkdir out

echo Compiling...
javac -d out src\weatherapp\WeatherData.java
javac -cp out -d out src\weatherapp\WeatherService.java
javac --module-path "%JAVAFX_PATH%" --add-modules javafx.controls -cp out -d out src\weatherapp\WeatherApp.java

echo.
echo ========================================
echo    Starting Weather Application...
echo ========================================
java --module-path "%JAVAFX_PATH%" --add-modules javafx.controls -cp out weatherapp.WeatherApp

echo.
pause