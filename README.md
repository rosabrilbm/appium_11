# Test App - Aplicación Flutter para Pruebas Automatizadas con Appium

## Descripción

Aplicación Flutter simple creada para fines de automatización de pruebas con Appium. Incluye un campo de texto, un botón y un mensaje de bienvenida personalizado.

## Requisitos

- Flutter 3.0.0 o superior
- Dart 3.0.0 o superior
- Android SDK (para compilar APK)
- Java Development Kit (JDK) 11 o superior

## Instalación

### 1. Instalar Flutter

Descargar e instalar Flutter desde: https://flutter.dev/docs/get-started/install

### 2. Verificar la instalación

```bash
flutter --version
dart --version
```

### 3. Obtener dependencias

Navegar a la carpeta del proyecto y ejecutar:

```bash
flutter pub get
```

## Características de la Aplicación

- **Campo de Texto (nameTextField)**: Permite al usuario ingresar su nombre
- **Botón (submitButton)**: Al presionarlo, muestra un mensaje personalizado
- **Mensaje (messageText)**: Muestra un mensaje de bienvenida o error según corresponda

Todos los widgets tienen Keys para facilitar la identificación durante las pruebas automatizadas.

## Ejecutar la Aplicación

### En emulador

```bash
flutter run
```

### En dispositivo físico

Conectar el dispositivo y ejecutar:

```bash
flutter run
```

### Construir APK de depuración

```bash
flutter build apk --debug
```

El APK se generará en:
```
build/app/outputs/flutter-apk/app-debug.apk
```

### Instalar APK en emulador/dispositivo

```bash
adb install build/app/outputs/flutter-apk/app-debug.apk
```

## Estructura del Proyecto

```
flutter_test_app/
├── lib/
│   └── main.dart              # Código principal de la aplicación
├── test/
│   └── widget_test.dart       # Pruebas de widgets
├── android/                   # Configuración de Android
├── ios/                       # Configuración de iOS
├── pubspec.yaml              # Dependencias del proyecto
├── analysis_options.yaml     # Opciones de análisis
└── README.md                 # Este archivo
```

## Package Name

El nombre del paquete es: `com.example.test_app`

Esto es importante para las pruebas automatizadas con Appium.

## Pruebas Automatizadas con Appium

Ver la documentación en: `Documentacion_Practica_Appium_Flutter.txt`

## Notas para Testing

- Todos los widgets importantes tienen Keys para facilitar la identificación
- La aplicación no requiere conexión a internet
- La aplicación es completamente stateless excepto por el formulario de entrada
- Ideal para pruebas de automatización básicas

## Solución de Problemas

### Error: "flutter: command not found"
- Asegúrate que Flutter esté en el PATH del sistema

### Error: "No devices found"
- Inicia el emulador: `emulator -avd <nombre_del_dispositivo>`
- O conecta un dispositivo físico

### Error de dependencias
- Ejecuta: `flutter clean` y luego `flutter pub get`
