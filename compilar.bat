@echo off
REM Script rápido para compilar el APK de prueba

echo ========================================
echo Compilando aplicación Flutter
echo ========================================

echo.
echo Limpiando proyecto previo...
flutter clean

echo.
echo Descargando dependencias...
flutter pub get

echo.
echo Compilando APK de depuración...
flutter build apk --debug

echo.
echo ========================================
echo Compilación completada!
echo ========================================
echo.
echo El APK se encuentra en:
echo build\app\outputs\flutter-apk\app-debug.apk
echo.
echo Para instalar en el emulador, ejecuta:
echo adb install build\app\outputs\flutter-apk\app-debug.apk
echo.
pause
