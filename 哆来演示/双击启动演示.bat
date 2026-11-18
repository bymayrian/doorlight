@echo off
chcp 65001 >nul
rem 哆来演示启动器：在本机起一个只有这台电脑能访问的小服务（http://localhost:17865），
rem 再用 Edge / Chrome 打开。这样浏览器会记住麦克风授权，只在第一次询问。
rem 演示窗口关掉约 90 秒后，这个服务会自动退出。
set "DEMO_DIR=%~dp0"
start "" powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "& (Join-Path $env:DEMO_DIR 'serve.ps1')"
