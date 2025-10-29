@echo off
echo ========================================
echo   CONFIGURACION DE ICONOS FLUTTER
echo ========================================
echo.

echo PASO 1: Verificando imagenes...
if not exist "assets\icons\app_icon.png" (
    echo ❌ ERROR: No se encontro assets\icons\app_icon.png
    echo.
    echo 📋 INSTRUCCIONES:
    echo 1. Descarga tu imagen de 512x512 desde Flaticon
    echo 2. Renombrala como "app_icon.png"
    echo 3. Colocala en: assets\icons\app_icon.png
    echo 4. Ejecuta este script de nuevo
    echo.
    pause
    exit /b 1
)

if not exist "assets\icons\splash_icon.png" (
    echo ⚠️  ADVERTENCIA: No se encontro splash_icon.png
    echo Usando app_icon.png como splash screen...
    copy "assets\icons\app_icon.png" "assets\icons\splash_icon.png"
)

echo ✅ Imagenes encontradas correctamente
echo.

echo PASO 2: Instalando dependencias...
flutter pub get
if %errorlevel% neq 0 (
    echo ❌ Error instalando dependencias
    pause
    exit /b 1
)
echo.

echo PASO 3: Generando iconos de la aplicacion...
dart run flutter_launcher_icons
if %errorlevel% neq 0 (
    echo ❌ Error generando iconos
    pause
    exit /b 1
)
echo.

echo PASO 4: Generando splash screen...
dart run flutter_native_splash:create
if %errorlevel% neq 0 (
    echo ❌ Error generando splash screen
    pause
    exit /b 1
)
echo.

echo ========================================
echo   ¡CONFIGURACION COMPLETADA! ✅
echo ========================================
echo.
echo Ahora puedes ejecutar: flutter run
echo.
pause