@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$b=Get-ChildItem jarvix.py.*.bak | Sort-Object Name | Select-Object -Last 1; if($b){Copy-Item $b.FullName jarvix.py -Force; 'Restored ' + $b.Name}else{'No backup found'}"
pause
