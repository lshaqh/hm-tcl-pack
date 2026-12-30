@echo off
chcp 65001 >nul
set "PY="
for %%P in ("F:\Program Files\Python313\python.exe" "C:\Program Files\Python313\python.exe" "C:\Python313\python.exe") do (
    if not defined PY if exist %%~P set "PY=%%~P"
)
if not defined PY set "PY=python"
"%PY%" "%~dp0hm_tcl_pack_gui.py" %*
if errorlevel 1 pause
