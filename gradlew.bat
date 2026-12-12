@echo off
setlocal
cd /d "%~dp0"
python tools\build\prepare_home.py
if errorlevel 1 exit /b 1
set "JAVA_CMD=java"
if defined JAVA_HOME set "JAVA_CMD=%JAVA_HOME%\bin\java.exe"
"%JAVA_CMD%" -classpath gradle\wrapper\gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain %*
exit /b %ERRORLEVEL%
