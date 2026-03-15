@echo off
REM Script para instalar el APK en el emulador

echo ========================================
echo Instalando APK en emulador/dispositivo
echo ========================================

echo.
echo Verificando dispositivos conectados...
adb devices

echo.
echo Instalando aplicación...
adb install build\app\outputs\flutter-apk\app-debug.apk

echo.
echo ========================================
echo ¡Instalación completada!
echo ========================================
echo.
echo Para verificar que está instalada, ejecuta:
echo adb shell pm list packages ^| findstr test_app
echo.
pause
