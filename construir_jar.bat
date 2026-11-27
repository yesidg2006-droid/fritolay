@echo off
chcp 65001 > nul
setlocal
echo ========================================================
echo   Construyendo FritoLay_Catalogo_2027.jar (Ejecutable)
echo ========================================================

if not exist bin mkdir bin

echo [1/4] Compilando codigo fuente...
javac -encoding UTF-8 -cp "bin;lib/*" -d bin ^
    src\com\fritolay\model\*.java ^
    src\com\fritolay\util\*.java ^
    src\com\fritolay\repository\*.java ^
    src\com\fritolay\service\*.java ^
    src\com\fritolay\view\components\*.java ^
    src\com\fritolay\view\auth\*.java ^
    src\com\fritolay\view\dashboard\*.java ^
    src\com\fritolay\Main.java

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Fallo la compilacion. Abortando construccion del JAR.
    pause
    exit /b 1
)

echo [2/4] Preparando empaquetado (clases, librerias y recursos)...
set STAGE=build_jar_tmp
if exist "%STAGE%" rmdir /s /q "%STAGE%"
mkdir "%STAGE%"

rem Extraer librerias de lib\ dentro del staging
pushd "%STAGE%"
for %%J in ("..\lib\*.jar") do (
    jar xf "%%~fJ"
)
rem Eliminar firmas digitales de JARs terceros para evitar SecurityException
if exist META-INF\*.SF del /q META-INF\*.SF
if exist META-INF\*.DSA del /q META-INF\*.DSA
if exist META-INF\*.RSA del /q META-INF\*.RSA
if exist META-INF\MANIFEST.MF del /q META-INF\MANIFEST.MF
popd

rem Copiar clases compiladas
xcopy /E /I /Y /Q bin\* "%STAGE%\" > nul

rem Copiar recursos graficos y semilla de catalogo dentro del JAR
if exist assets xcopy /E /I /Y /Q assets "%STAGE%\assets\" > nul
if exist data\catalogo_2027.csv (
    if not exist "%STAGE%\assets" mkdir "%STAGE%\assets"
    copy /Y data\catalogo_2027.csv "%STAGE%\assets\catalogo_2027.csv" > nul
)

echo [3/4] Generando MANIFEST.MF y empaquetando FritoLay_Catalogo_2027.jar...
(
    echo Manifest-Version: 1.0
    echo Main-Class: com.fritolay.Main
) > "%STAGE%\MANIFEST.MF"

if exist FritoLay_Catalogo_2027.jar del /q FritoLay_Catalogo_2027.jar
jar cfm FritoLay_Catalogo_2027.jar "%STAGE%\MANIFEST.MF" -C "%STAGE%" .

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudo crear FritoLay_Catalogo_2027.jar.
    rmdir /s /q "%STAGE%"
    pause
    exit /b 1
)

echo [4/4] Limpiando archivos temporales...
rmdir /s /q "%STAGE%"

echo ========================================================
echo   [OK] FritoLay_Catalogo_2027.jar creado con exito!
echo   Ejecutalo con: java -jar FritoLay_Catalogo_2027.jar
echo ========================================================
pause
