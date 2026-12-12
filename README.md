# TaskFlow

Aplicación móvil académica de consulta y organización de tareas desarrollada con Flutter y Dart. Presenta estadísticas, tareas y responsables desde una API REST de demostración, con favoritos guardados en el dispositivo.

## 1. Datos académicos

- Universidad: ECOTEC.
- Estudiante: Walter Richard Vallejo Montero.
- Carrera: Sistemas.
- Asignatura: Programación para Dispositivos Móviles.
- Docente: Gregorio Cruz.

## 2. Objetivo y alcance

Separar la presentación, la gestión de estado y el acceso a datos en una aplicación móvil. TaskFlow consulta tareas existentes; no modifica las tareas en el servidor. Los datos de JSONPlaceholder son ficticios, y los títulos originales de las tareas se conservan en inglés. La interfaz está en español.

## 3. Tecnologías

- Flutter y Dart; interfaz Material.
- `http`: peticiones HTTP.
- `provider`: gestión de estado compartido.
- `shared_preferences`: persistencia local de identificadores de favoritos.
- Git: control de versiones.

Las versiones concretas de los paquetes están registradas en `pubspec.yaml` y `pubspec.lock`.

## 4. Instalación y ejecución

Requisitos: Flutter, Android SDK, Git y un emulador Android o teléfono compatible. El entorno utilizado en el proyecto incluye Flutter 3.50.2, Dart 3.14.2, Android SDK Platform 36 y NDK 28.2.13676358.

Desde la raíz del repositorio:

```powershell
flutter pub get
flutter doctor -v
flutter devices
flutter run
```

## 5. Arquitectura y organización

```text
lib/
  main.dart
  models/       # Task y User
  services/     # ApiService
  providers/    # TaskProvider y FavoritesProvider
  screens/      # Panel, navegación, tareas, detalles, usuarios y favoritos
  theme/        # Tema visual compartido
  widgets/      # Componentes reutilizables
test/           # Pruebas unitarias y de widgets
```

Flujo: API REST → ApiService → modelos Dart → Provider → interfaz. La interfaz observa el estado mediante `context.watch`; la lógica comunica cambios con `notifyListeners()`.

## 6. API REST y funcionalidades

Servicio: https://jsonplaceholder.typicode.com/

| Método | Recurso | Uso |
| --- | --- | --- |
| GET | /todos | Consultar tareas y calcular indicadores |
| GET | /users | Consultar responsables |

Se incluyen navegación inferior, listado, detalle, búsqueda por título, filtros de estado, validación de búsqueda y estados de carga, error y reintento. El permiso de Internet está en el manifiesto principal de Android.

## 7. Investigación aplicada: Provider y persistencia

Provider permite compartir el estado por encima de las pantallas y actualizar los widgets interesados. `TaskProvider` conserva las tareas, usuarios, indicadores y errores. `FavoritesProvider` conserva los identificadores de tareas favoritas y los escribe en `SharedPreferences`. Al reiniciar la aplicación se recuperan esos identificadores. Para mostrar los detalles de las tareas se necesita que la API esté accesible; no existe un caché completo de tareas para uso sin Internet.

Una alternativa sería `setState`, útil para estados locales como un filtro, pero menos conveniente cuando distintas pantallas comparten los mismos favoritos. En este proyecto se usan ambas técnicas según el alcance del estado.

## 8. Pruebas y compilación

```powershell
flutter analyze
flutter test
flutter build apk --debug
```

El APK de pruebas se genera normalmente en `build/app/outputs/flutter-apk/app-debug.apk`. Las pruebas automatizadas utilizan datos simulados para comprobar indicadores, recuperación de errores, navegación, búsqueda, conversión JSON y favoritos. No sustituyen las pruebas manuales con conexión real.

Antes de entregar: verificar datos de la API, filtros, detalle, persistencia después de cerrar y reabrir, error sin conexión y reintento. Adjuntar capturas reales y el APK o video según las instrucciones de la actividad.

## 9. Colaboración y evidencias

Los cambios se registran mediante commits descriptivos. La publicación, los Pull Requests aportados y recibidos, las revisiones, los merges y las capturas de GitHub deben documentarse después de realizarse realmente. Completar esta sección con los enlaces y resultados verificados antes de la entrega. No se incluyen contribuciones de compañeros sin confirmar.

## 10. Referencias y declaración de apoyo de IA

- Flutter: https://docs.flutter.dev/
- Dart: https://dart.dev/guides
- Provider: https://pub.dev/packages/provider
- SharedPreferences: https://pub.dev/packages/shared_preferences
- HTTP: https://pub.dev/packages/http
- JSONPlaceholder: https://jsonplaceholder.typicode.com/
- Git: https://git-scm.com/doc

Se utilizó ChatGPT como apoyo para la configuración del entorno, generación y explicación de código, diagnóstico de errores, scripts de automatización y propuestas de documentación. La implementación se ejecutó y validó en el entorno local mediante los comandos indicados. El estudiante debe revisar esta declaración y completar las pruebas manuales y la colaboración académica antes de entregar.

## Descarga de la aplicacion Android

Version oficial para evaluacion academica - ECOTEC.

- [TaskFlow v1.0.0](https://github.com/RichardValle06/taskflow/releases/tag/v1.0.0)
- [Descargar APK](https://github.com/RichardValle06/taskflow/releases/download/v1.0.0/app-debug.apk)

