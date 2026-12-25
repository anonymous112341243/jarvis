@echo off
cd /d "%~dp0"
echo Closing any old copies of JARVIS...
taskkill /f /im JARVIS.exe >nul 2>&1
powershell -NoProfile -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -like 'python*' -and $_.CommandLine -like '*jarvix.py*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"

set "ENV=%LocalAppData%\JARVIS-env"
"%ENV%\Scripts\python.exe" -c "import pip._internal.cli, anthropic, speech_recognition, pyautogui, sounddevice, pyperclip, docx, fpdf, openpyxl, pptx" >nul 2>&1 && goto run

echo Setting up a fresh copy of Python for JARVIS. This takes a few minutes...
if exist "%ENV%" rmdir /s /q "%ENV%"
set "PY=py -3.13"
%PY% --version >nul 2>&1 && goto make
winget install -e --id Python.Python.3.13 --scope user --accept-package-agreements --accept-source-agreements
%PY% --version >nul 2>&1 && goto make
set PY="%LocalAppData%\Programs\Python\Python313\python.exe"
:make
%PY% -m venv "%ENV%" || goto fail
"%ENV%\Scripts\python.exe" -m pip install --no-cache-dir anthropic SpeechRecognition pyautogui pillow sounddevice pyperclip python-docx fpdf2 openpyxl python-pptx || goto fail

:run
"%ENV%\Scripts\python.exe" -X faulthandler jarvix.py
pause
exit /b

:fail
echo.
echo Setup failed. Check you have a few GB free on C:, then send a screenshot of this window.
pause
