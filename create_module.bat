@echo off
REM ============================================
REM   Generateur de nouveau module Odoo
REM   Cree une structure complete dans custom_addons
REM ============================================

cd /d "%~dp0"

set "ADDONS_DIR=%~dp0odoo\custom_addons"

echo ============================================
echo    Creation d'un nouveau module Odoo
echo ============================================
echo.

set /p MODULE_NAME=Nom du module (ex: my_module) :

if "%MODULE_NAME%"=="" (
    echo.
    echo [ERREUR] Aucun nom fourni. Annulation.
    pause
    exit /b 1
)

if exist "%ADDONS_DIR%\%MODULE_NAME%" (
    echo.
    echo [ERREUR] Le module "%MODULE_NAME%" existe deja dans custom_addons.
    pause
    exit /b 1
)

echo.
echo Generation de la structure du module "%MODULE_NAME%"...
echo.

"%~dp0venv\Scripts\python.exe" "%~dp0odoo\odoo-bin" scaffold "%MODULE_NAME%" "%ADDONS_DIR%"

if errorlevel 1 (
    echo.
    echo [ERREUR] La generation a echoue.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  Module cree avec succes !
echo  Emplacement : %ADDONS_DIR%\%MODULE_NAME%
echo ============================================
echo.
echo Structure generee :
echo   %MODULE_NAME%\
echo     __init__.py
echo     __manifest__.py
echo     controllers\  (controllers.py)
echo     models\       (models.py)
echo     views\        (views.xml, templates.xml)
echo     security\     (ir.model.access.csv)
echo     demo\         (demo.xml)
echo.
echo Prochaines etapes :
echo   1. Redemarrez Odoo (run_odoo.bat)
echo   2. Activez le mode developpeur
echo   3. Apps - Update Apps List - cherchez "%MODULE_NAME%"
echo.

pause
