@echo off
echo ========================================
echo Telechargement JavaFX depuis Maven
echo ========================================
echo.

REM Creer les dossiers
if not exist "javafx\lib" mkdir javafx\lib

echo Telechargement des bibliotheques JavaFX...
echo.

echo [1/3] Telechargement de javafx-controls...
powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/openjfx/javafx-controls/21/javafx-controls-21-win.jar' -OutFile 'javafx\lib\javafx-controls-21-win.jar'"

echo [2/3] Telechargement de javafx-fxml...
powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/openjfx/javafx-fxml/21/javafx-fxml-21-win.jar' -OutFile 'javafx\lib\javafx-fxml-21-win.jar'"

echo [3/3] Telechargement de javafx-base...
powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/openjfx/javafx-base/21/javafx-base-21-win.jar' -OutFile 'javafx\lib\javafx-base-21-win.jar'"

echo.
echo Telechargement de javafx-graphics...
powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/openjfx/javafx-graphics/21/javafx-graphics-21-win.jar' -OutFile 'javafx\lib\javafx-graphics-21-win.jar'"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [SUCCES] JavaFX telecharge avec succes!
    echo.
    echo Vous pouvez maintenant lancer: build_and_run_javafx_maven.bat
    echo.
) else (
    echo.
    echo [ERREUR] Echec du telechargement
    echo.
)

pause
