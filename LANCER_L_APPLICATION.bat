@echo off
echo ========================================
echo Compilation et Execution avec JavaFX Maven
echo ========================================
echo.

REM Verifier Java
where javac >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Java JDK non trouve
    pause
    exit /b 1
)

REM Verifier JavaFX
if not exist "javafx\lib\javafx-controls-21-win.jar" (
    echo [ERREUR] JavaFX non trouve!
    echo.
    echo Telechargez JavaFX avec: telecharger_javafx_maven.bat
    echo.
    pause
    exit /b 1
)

REM Creer les dossiers
if not exist "out" mkdir out
if not exist "out\view" mkdir out\view

echo [1/3] Compilation...
javac --module-path "javafx\lib" --add-modules javafx.controls,javafx.fxml -encoding UTF-8 -cp "lib\*;javafx\lib\*" -d out src\connection\*.java src\modele\*.java src\implementation\*.java src\Controller\*.java src\Main.java

if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Echec de la compilation
    pause
    exit /b 1
)

echo [2/3] Copie des ressources...
copy /Y src\view\Interface.fxml out\view\ >nul

echo [3/3] Lancement...
echo.
java --module-path "javafx\lib" --add-modules javafx.controls,javafx.fxml -cp "out;lib\*;javafx\lib\*" Main

pause
