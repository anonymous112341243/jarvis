@echo off
echo Removing generated styles and panels from JARVIS...
if exist "%USERPROFILE%\jarvis_design.json" move /y "%USERPROFILE%\jarvis_design.json" "%USERPROFILE%\jarvis_design.backup.json"
echo Done. Close JARVIS and start it again.
pause
