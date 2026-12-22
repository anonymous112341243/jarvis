@echo off
cd /d "%~dp0"
set "PY313=py -3.13"
%PY313% --version >nul 2>&1 && goto found
echo Installing Python 3.13...
winget install -e --id Python.Python.3.13 --scope user --accept-package-agreements --accept-source-agreements
%PY313% --version >nul 2>&1 && goto found
set PY313="%LocalAppData%\Programs\Python\Python313\python.exe"
%PY313% --version >nul 2>&1 && goto found
echo Python 3.13 is not installed. Get the 64-bit installer from python.org/downloads
goto fail
:found
%PY313% -m venv --clear .venv || goto fail
.venv\Scripts\python -m pip install anthropic SpeechRecognition pyttsx3 pyautogui pillow pyaudio pyperclip psutil pyinstaller || goto fail
.venv\Scripts\python -m PyInstaller --noconfirm --onefile --name JARVIS --hidden-import pyttsx3.drivers --hidden-import pyttsx3.drivers.sapi5 jarvix.py || goto fail
echo.
echo Done. Your program is dist\JARVIS.exe
pause
exit /b
:fail
echo.
echo Build failed. Copy the error above and send it to Claude.
pause
