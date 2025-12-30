@echo off
echo ========================================
echo Configuration de la Base de Donnees
echo Utilisation de XAMPP MySQL
echo ========================================
echo.

REM Chemins communs pour XAMPP
set MYSQL_PATH=C:\xampp\mysql\bin\mysql.exe

REM Verifier si MySQL existe
if not exist "%MYSQL_PATH%" (
    echo [ERREUR] MySQL de XAMPP non trouve a: %MYSQL_PATH%
    echo.
    echo Veuillez verifier le chemin d'installation de XAMPP
    echo Chemins possibles:
    echo   - C:\xampp\mysql\bin\mysql.exe
    echo   - D:\xampp\mysql\bin\mysql.exe
    echo.
    pause
    exit /b 1
)

echo MySQL de XAMPP detecte!
echo.
echo Entrez votre mot de passe MySQL root (ou appuyez sur Entree si vide):
set /p MYSQL_PASSWORD=

echo.
echo Creation de la table dans la base gestion_de_ocp...

if "%MYSQL_PASSWORD%"=="" (
    "%MYSQL_PATH%" -u root gestion_de_ocp < src\basedonne_table_only.sql
) else (
    "%MYSQL_PATH%" -u root -p%MYSQL_PASSWORD% gestion_de_ocp < src\basedonne_table_only.sql
)

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [SUCCES] Table 'Employe' creee avec succes dans 'gestion_de_ocp'!
    echo.
) else (
    echo.
    echo [ERREUR] Echec de la creation de la table
    echo Verifiez que:
    echo   1. MySQL est demarre dans XAMPP
    echo   2. La base 'gestion_de_ocp' existe
    echo   3. Le mot de passe est correct
    echo.
)

pause
