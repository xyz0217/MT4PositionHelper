@echo off
chcp 65001 >nul
title IQ Option MT4 Bridge

:loop
python -u "%~dp0IQ_Option_Bridge.py"
set "EXIT_CODE=%ERRORLEVEL%"

:: 0 = Ctrl+C 正常退出, 2 = 已有实例在运行或端口被占用（不再循环拉起）
if "%EXIT_CODE%"=="0" goto end
if "%EXIT_CODE%"=="2" goto end

echo [WARN] 脚本异常退出 (code=%EXIT_CODE%)，3 秒后自动重启（按 Ctrl+C 取消）...
timeout /t 3 /nobreak >nul
goto loop

:end
pause
