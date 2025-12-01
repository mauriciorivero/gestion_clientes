# Gestión de Clientes

Aplicación móvil desarrollada en Flutter para la gestión completa de clientes/usuarios. Este proyecto permite realizar operaciones CRUD (Crear, Leer, Actualizar y Eliminar) sobre una base de datos de clientes mediante una API REST.

## 📋 Descripción

**Gestión de Clientes** es una aplicación multiplataforma desarrollada en Flutter que proporciona una interfaz intuitiva y moderna para administrar información de clientes. La aplicación se conecta a un backend REST API para realizar todas las operaciones de gestión de datos.

### Características Principales

- ✅ **Listado de Clientes**: Visualización completa de todos los clientes registrados
- ✅ **Detalle de Cliente**: Visualización detallada de la información de cada cliente
- ✅ **Crear Cliente**: Formulario para registrar nuevos clientes
- ✅ **Editar Cliente**: Modificación de información existente
- ✅ **Eliminar Cliente**: Eliminación de clientes con confirmación
- ✅ **Navegación Intuitiva**: Flujo de navegación entre pantallas
- ✅ **Manejo de Errores**: Gestión completa de errores y estados de carga
- ✅ **Validación de Formularios**: Validación en tiempo real de campos requeridos
- ✅ **Selector de Fecha**: Interfaz amigable para seleccionar fechas de nacimiento

## 🛠️ Tecnologías Utilizadas

- **Flutter**: Framework multiplataforma para desarrollo móvil
- **Dart**: Lenguaje de programación
- **HTTP**: Cliente HTTP para comunicación con API REST
- **Material Design 3**: Sistema de diseño moderno de Google
- **FutureBuilder**: Widget para manejo de operaciones asíncronas

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                          # Punto de entrada de la aplicación
├── models/
│   └── usuario_model.dart            # Modelo de datos Usuario
├── screens/
│   ├── welcome_screen.dart           # Pantalla de bienvenida
│   ├── client_list_screen.dart       # Pantalla de listado de clientes
│   ├── client_detail_screen.dart     # Pantalla de detalle de cliente
│   └── edit_client_screen.dart       # Pantalla de crear/editar cliente
└── services/
    └── api_service.dart              # Servicio para comunicación con la API
```

## 📦 Dependencias

Las dependencias principales del proyecto se encuentran en `pubspec.yaml`:

- `flutter`: SDK de Flutter
- `cupertino_icons: ^1.0.8`: Iconos de estilo iOS
- `http: ^1.6.0`: Cliente HTTP para peticiones a la API

## ⚙️ Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (versión 3.9.2 o superior)
- [Dart SDK](https://dart.dev/get-dart) (incluido con Flutter)
- Un editor de código (VS Code, Android Studio, etc.)
- Un emulador/simulador móvil o un dispositivo físico
- **Backend API REST** ejecutándose en `http://localhost:3000` (o configurar según tu entorno)

### Nota sobre la URL de la API

La aplicación está configurada para conectarse a:
- **Android Emulator**: `http://10.0.2.2:3000/api`
- **iOS Simulator/Web**: `http://localhost:3000/api`

Para cambiar la configuración, edita la variable `baseUrl` en `lib/services/api_service.dart`.

## 🚀 Instalación

1. **Clonar el repositorio** (o descargar el proyecto):
   ```bash
   git clone <url-del-repositorio>
   cd gestion_clientes
   ```

2. **Instalar las dependencias**:
   ```bash
   flutter pub get
   ```

3. **Verificar la instalación**:
   ```bash
   flutter doctor
   ```

## 🔧 Configuración

1. **Asegúrate de que tu backend API esté ejecutándose** en el puerto 3000 con los siguientes endpoints:

   - `GET /api/usuarios` - Obtener todos los usuarios
   - `GET /api/usuarios/:id` - Obtener un usuario por ID
   - `POST /api/usuarios` - Crear un nuevo usuario
   - `PUT /api/usuarios/:id` - Actualizar un usuario
   - `DELETE /api/usuarios/:id` - Eliminar un usuario

2. **Ajustar la URL de la API** si es necesario en `lib/services/api_service.dart`:
   ```dart
   static const String baseUrl = 'http://10.0.2.2:3000/api';
   ```

## 📱 Ejecutar la Aplicación

### Android
```bash
flutter run
```

### iOS
```bash
flutter run
```

### Web
```bash
flutter run -d chrome
```

## 📖 Uso de la Aplicación

### Flujo de Navegación

1. **Pantalla de Bienvenida**
   - Al abrir la aplicación, se muestra una pantalla de bienvenida
   - Presiona el botón "Ver Clientes" para acceder al listado

2. **Listado de Clientes**
   - Muestra todos los clientes registrados en la base de datos
   - Cada cliente muestra su nombre completo y ID
   - **Acciones disponibles**:
     - Tocar un cliente para ver sus detalles
     - Botón de eliminar (icono de papelera) para borrar un cliente
   - Botón flotante (+) para crear un nuevo cliente (pendiente de implementar)

3. **Detalle del Cliente**
   - Muestra toda la información del cliente seleccionado:
     - ID
     - Primer nombre
     - Primer apellido
     - Fecha de nacimiento
   - **Botones**:
     - **Editar**: Navega a la pantalla de edición
     - **Eliminar**: Elimina el cliente (con confirmación mediante SnackBar)

4. **Crear/Editar Cliente**
   - Formulario con los siguientes campos:
     - **Primer Nombre** (requerido)
     - **Primer Apellido** (requerido)
     - **Fecha de Nacimiento** (opcional, seleccionable mediante date picker)
   - **Botones**:
     - **Cancelar**: Regresa sin guardar cambios
     - **Guardar**: Guarda o actualiza el cliente

## 🗂️ Modelo de Datos

### Usuario

El modelo `Usuario` representa a un cliente en el sistema:

```dart
class Usuario {
  int? id;                    // ID único del usuario (generado por el backend)
  String primerNombre;        // Primer nombre (requerido)
  String primerApellido;      // Primer apellido (requerido)
  DateTime? fechaNacimiento;  // Fecha de nacimiento (opcional)
}
```

### Formato JSON

**Envío a la API (POST/PUT)**:
```json
{
  "primer_nombre": "Juan",
  "primer_apellido": "Pérez",
  "fecha_nacimiento": "1990-05-15"
}
```

**Respuesta de la API (GET)**:
```json
{
  "id": 1,
  "primer_nombre": "Juan",
  "primer_apellido": "Pérez",
  "fecha_nacimiento": "1990-05-15"
}
```

## 🔌 Endpoints de la API

El servicio `ApiService` realiza las siguientes operaciones:

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| GET | `/api/usuarios` | Obtener lista de todos los usuarios |
| GET | `/api/usuarios/:id` | Obtener un usuario específico |
| POST | `/api/usuarios` | Crear un nuevo usuario |
| PUT | `/api/usuarios/:id` | Actualizar un usuario existente |
| DELETE | `/api/usuarios/:id` | Eliminar un usuario |

## 🎨 Características de la UI

- **Material Design 3**: Interfaz moderna y consistente
- **Indicadores de carga**: Muestra estado de carga durante peticiones
- **Mensajes de retroalimentación**: SnackBars para informar al usuario
- **Validación de formularios**: Campos requeridos con mensajes de error
- **Manejo de errores**: Mensajes claros cuando ocurren problemas

## 🐛 Manejo de Errores

La aplicación incluye manejo de errores en todas las operaciones:

- **Errores de conexión**: Muestra mensajes informativos
- **Errores de validación**: Validación en tiempo real en formularios
- **Errores de API**: Mensajes específicos según el código de estado HTTP
- **Estados vacíos**: Manejo cuando no hay datos disponibles

## 🧪 Testing

El proyecto incluye un archivo de prueba básico en `test/widget_test.dart`. Para ejecutar las pruebas:

```bash
flutter test
```

## 📝 Notas de Desarrollo

- La aplicación está diseñada siguiendo las mejores prácticas de Flutter
- Arquitectura por capas separando modelos, servicios y vistas
- Uso de `FutureBuilder` para operaciones asíncronas
- Implementación de `StatefulWidget` para manejo de estado
- Navegación usando `Navigator` de Flutter

## 🔐 Consideraciones de Seguridad

- La aplicación está configurada para desarrollo local
- Para producción, considerar:
  - Implementar autenticación
  - Usar HTTPS
  - Validar y sanitizar datos del lado del servidor
  - Implementar manejo seguro de tokens/sesiones

## 📄 Licencia

Este proyecto fue desarrollado como trabajo final para el curso de desarrollo móvil del SENA.

## 👥 Autor

Desarrollado como parte del Trabajo Final del curso **3065909 - Móviles** del SENA 2025.

## 📚 Recursos Adicionales

- [Documentación de Flutter](https://docs.flutter.dev/)
- [Guía de Dart](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [Paquete HTTP de Dart](https://pub.dev/packages/http)

---

**Versión**: 1.0.0+1

**Última actualización**: 2025
