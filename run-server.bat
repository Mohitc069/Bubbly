@echo off
cd /d "%~dp0"
if not exist build\classes mkdir build\classes
echo Compiling Java sources...
javac -d build\classes src\chatting\application\*.java
echo Copying icons...java -jar server.jar
java -jar client.jar
robocopy "%~dp0src\icons" "%~dp0build\classes\icons" /E >nul
echo Starting Server...
java -cp build\classes chatting.application.Server
