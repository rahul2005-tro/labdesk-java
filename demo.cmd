@echo off
cd /d "%~dp0"
call build.cmd
if errorlevel 1 goto failed
java -cp out labdesk.Demo
pause
exit /b 0
:failed
echo Install JDK 17 or newer and ensure java and javac are on PATH.
pause
exit /b 1
