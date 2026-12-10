@echo off
cd /d "%~dp0"
if not exist out mkdir out
javac --release 17 -encoding UTF-8 -d out src\labdesk\LabService.java src\labdesk\Store.java src\labdesk\Main.java src\labdesk\Demo.java test\labdesk\LabServiceTest.java
exit /b %errorlevel%
