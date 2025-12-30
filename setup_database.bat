@echo off
echo ========================================
echo Configuration de la Base de Donnees
echo ========================================
echo.

REM Verifier si MySQL est accessible
where mysql >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] MySQL n'est pas trouve dans le PATH
    echo.
    echo Veuillez installer MySQL ou ajouter son chemin au PATH
    echo Chemins communs:
    echo   - C:\Program Files\MySQL\MySQL Server 8.0\bin
    echo   - C:\xampp\mysql\bin
    echo.
    pause
    exit /b 1
)

echo MySQL detecte!
echo.
echo Entrez votre mot de passe MySQL root (ou appuyez sur Entree si vide):
set /p MYSQL_PASSWORD=

echo.
echo Creation de la base de donnees...
mysql -u root -p%MYSQL_PASSWORD% < src\basedonne.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [SUCCES] Base de donnees 'gestion_ocp' creee avec succes!
    echo.
) else (
    echo.
    echo [ERREUR] Echec de la creation de la base de donnees
    echo Verifiez votre mot de passe et que MySQL est demarre
    echo.
)

pause
