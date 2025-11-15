@echo off
setlocal

echo Cleaning project...
if exist out rmdir /s /q out
mkdir out

echo Compiling...
javac --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -d out src\weatherapp\WeatherData.java
javac --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -cp out -d out src\weatherapp\WeatherService.java
javac --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -cp out -d out src\weatherapp\WeatherController.java
javac --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -cp out -d out src\weatherapp\WeatherApp.java
javac --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -cp out -d out src\weatherapp\Main.java

if exist resources xcopy resources out\resources /E /I /Y

echo Running...
java --module-path "C:\openjfx-17.0.17_windows-x64_bin-sdk\javafx-sdk-17.0.17\lib" --add-modules javafx.controls,javafx.fxml -cp "out;out\resources" weatherapp.Main

pause