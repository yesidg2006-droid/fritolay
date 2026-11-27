@echo off
chcp 65001 > nul
echo ========================================================
echo   Compilando Catalogo Frito-Lay 2027 (Java Swing + SQLite + FlatLaf)
echo ========================================================

if not exist bin mkdir bin

echo Compilando codigo fuente con UTF-8 y librerias en lib\...
javac -encoding UTF-8 -cp "bin;lib/*" -d bin ^
    src\com\fritolay\model\*.java ^
    src\com\fritolay\util\*.java ^
    src\com\fritolay\repository\*.java ^
    src\com\fritolay\service\*.java ^
    src\com\fritolay\view\components\*.java ^
    src\com\fritolay\view\auth\*.java ^
    src\com\fritolay\view\dashboard\*.java ^
    src\com\fritolay\Main.java

if %ERRORLEVEL% EQU 0 (
    echo [OK] Compilacion completada con exito en la carpeta /bin.
) else (
    echo [ERROR] Hubo un problema durante la compilacion.
)
pause
