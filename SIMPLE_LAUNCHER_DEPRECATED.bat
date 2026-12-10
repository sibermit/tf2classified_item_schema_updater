@echo off
REM Simple launcher that ALWAYS stays open
cls
echo Starting TF2 Classified Schema Updater...
echo.
python tf2_schema_updater.py
echo.
echo.
echo Press any key to close this window...
pause >nul
