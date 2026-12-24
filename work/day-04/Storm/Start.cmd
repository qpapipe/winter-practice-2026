@echo off
cd /d "%~dp0"
java -jar Studio.jar
if errorlevel 1 pause
