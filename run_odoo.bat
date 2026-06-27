@echo off
REM ============================================
REM   Lancement du serveur Odoo
REM ============================================

cd /d "%~dp0"

echo Demarrage du serveur Odoo...
echo Interface web : http://localhost:8069
echo (Ctrl+C pour arreter)
echo.

"%~dp0venv\Scripts\python.exe" "%~dp0odoo\odoo-bin" -c "%~dp0odoo.conf"

pause
