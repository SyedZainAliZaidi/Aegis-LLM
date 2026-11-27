@echo off
title AegisLLM Gateway
echo Starting AegisLLM Backend and Frontend...
powershell -ExecutionPolicy Bypass -File "%~dp0start.ps1"
pause
