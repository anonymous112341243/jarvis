@echo off
echo Installing Ollama and a small free model (a few GB of downloads).
pause
winget install -e --id Ollama.Ollama --accept-package-agreements --accept-source-agreements
set "OLLAMA=%LocalAppData%\Programs\Ollama\ollama.exe"
if not exist "%OLLAMA%" goto fail
start "" /min "%OLLAMA%" serve
timeout /t 5 >nul
"%OLLAMA%" pull qwen3:8b || goto fail
"%OLLAMA%" pull qwen3:1.7b || goto fail
echo Getting the model that can see your screen (about 3 GB)...
"%OLLAMA%" pull qwen2.5vl:3b || goto fail
echo.
echo Ollama is ready. Type hello in JARVIS.
pause
exit /b
:fail
echo.
echo Setup failed. Copy the error above and send it to Claude.
pause
