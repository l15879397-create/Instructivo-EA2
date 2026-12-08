# ☕ Sistema de Inventario y Ventas – Cafetería

Aplicación móvil desarrollada con Flutter y Dart para administrar los productos y las ventas de la unidad productiva Cafetería del Centro de Gestión y Desarrollo Sostenible Surcolombiano.

## 👨‍💻 Información del proyecto

| Dato | Información |
|---|---|
| Aprendiz | [Nombre completo del aprendiz] |
| Programa | Análisis y Desarrollo de Software |
| Ficha | 3410385 |
| Centro de formación | Centro de Gestión y Desarrollo Sostenible Surcolombiano |
| Unidad productiva | Cafetería |
| Evidencia | EA2 – Taller de construcción de interfaces móviles |
| Actividad | AA3 |
| Lenguaje | Dart |
| Framework | Flutter |
| Base de datos | SQLite |

## 📋 Descripción del proyecto

El proyecto consiste en desarrollar una aplicación móvil para gestionar el inventario y las ventas de la unidad productiva Cafetería.

La aplicación permite administrar los productos disponibles, registrar nuevos productos, consultar el inventario, modificar información, eliminar productos y registrar ventas.

También permite consultar el historial de ventas y visualizar información resumida sobre el inventario y las ventas realizadas durante el día.

La información se almacena localmente mediante SQLite, permitiendo que los datos permanezcan guardados incluso después de cerrar la aplicación.

## 🎯 Objetivo general

Desarrollar una aplicación móvil utilizando Flutter que permita gestionar eficientemente el inventario y las ventas de la cafetería, implementando interfaces de usuario, formularios, navegación entre pantallas y persistencia de datos mediante SQLite.

## ⚙️ Tecnologías utilizadas

- **Flutter:** Framework utilizado para desarrollar la aplicación móvil.
- **Dart:** Lenguaje de programación.
- **SQLite:** Base de datos local para almacenar productos y ventas.
- **sqflite:** Paquete para realizar operaciones con SQLite.
- **path:** Administración de rutas de almacenamiento.
- **Provider:** Administración del estado compartido.
- **intl:** Formateo de fechas y valores monetarios.
- **Visual Studio Code:** Entorno de desarrollo.

## 🚀 Funcionalidades principales

1. **Inicio:** Presenta un resumen de productos activos, productos con stock bajo y total vendido durante el día.
2. **Productos:** Permite consultar, buscar y filtrar los productos registrados.
3. **Formulario de productos:** Permite registrar y editar productos mediante validaciones.
4. **Registrar venta:** Permite seleccionar productos, indicar cantidades y medios de pago, calculando automáticamente el total.
5. **Historial de ventas:** Permite consultar las ventas realizadas, mostrando el producto, la fecha y el valor de cada operación.

## 📌 Requerimientos funcionales

| Código | Descripción | Estado |
|---|---|---|
| RF01 | Mostrar resumen de productos activos, stock bajo y ventas del día. | Pendiente de verificar |
| RF02 | Listar productos ordenados por nombre con su información y existencias. | Pendiente de verificar |
| RF03 | Buscar productos por nombre. | Pendiente de verificar |
| RF04 | Filtrar productos por categoría. | Pendiente de verificar |
| RF05 | Registrar productos mediante un formulario con validaciones. | Pendiente de verificar |
| RF06 | Editar productos utilizando el formulario existente. | Pendiente de verificar |
| RF07 | Eliminar productos previa confirmación. | Pendiente de verificar |
| RF08 | Registrar ventas calculando automáticamente el total. | Pendiente de verificar |
| RF09 | Consultar el historial de ventas y el total vendido. | Pendiente de verificar |
| RF10 | Navegar entre las cinco pantallas de la aplicación. | Pendiente de verificar |

> Actualizar los estados según las funcionalidades que estén implementadas y probadas en el proyecto.

## 🗄️ Base de datos SQLite

La aplicación utiliza una base de datos local llamada `ventas.db`, que contiene dos tablas principales:

### Tabla productos

Almacena la información de los productos de la cafetería.

- id
- nombre
- categoria
- precio
- stock
- unidad_medida
- activo

### Tabla ventas

Almacena los registros de las ventas realizadas.

- id
- producto_id
- cantidad
- precio_unitario
- total
- medio_pago
- fecha

Las dos tablas se relacionan mediante la llave foránea `producto_id`.

## 📁 Estructura del proyecto

```text
ea2_ventas_cafeteria/
│
├── docs/
│   ├── bocetos/
│   └── capturas/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── producto.dart
│   │   └── venta.dart
│   │
│   ├── database/
│   │   └── database_helper.dart
│   │
│   ├── providers/
│   │   ├── producto_provider.dart
│   │   └── venta_provider.dart
│   │
│   ├── screens/
│   │   ├── inicio_page.dart
│   │   ├── productos_page.dart
│   │   ├── producto_form_page.dart
│   │   ├── venta_form_page.dart
│   │   └── ventas_page.dart
│   │
│   ├── widgets/
│   │   ├── tarjeta_resumen.dart
│   │   └── etiqueta_stock.dart
│   │
│   └── utils/
│       ├── formatos.dart
│       └── validadores.dart
│
├── docs/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

## 📦 Instalación y ejecución

Para ejecutar el proyecto es necesario tener instalado Flutter SDK, Dart y Visual Studio Code.

### 1. Clonar el repositorio

```bash
git clone URL_DEL_REPOSITORIO
```

### 2. Ingresar a la carpeta del proyecto

```bash
cd ea2_ventas_cafeteria
```

### 3. Instalar las dependencias

```bash
flutter pub get
```

### 4. Verificar la configuración de Flutter

```bash
flutter doctor
```

### 5. Ejecutar la aplicación

Conectar un dispositivo Android o iniciar un emulador y ejecutar:

```bash
flutter run
```

## 🖼️ Bocetos de las interfaces

Los bocetos de las cinco pantallas se encuentran en la carpeta `docs/bocetos/`.

### Pantalla 1 – Inicio

![Boceto de inicio](docs/bocetos/inicio.png)

### Pantalla 2 – Productos

![Boceto de productos](docs/bocetos/productos.png)

### Pantalla 3 – Formulario de productos

![Boceto del formulario](docs/bocetos/formulario_producto.png)

### Pantalla 4 – Registrar venta

![Boceto de venta](docs/bocetos/registrar_venta.png)

### Pantalla 5 – Historial de ventas

![Boceto del historial](docs/bocetos/historial_ventas.png)

## 📸 Capturas de la aplicación funcionando

Las capturas de pantalla de la aplicación se almacenan en `docs/capturas/`.

### Inicio
![Pantalla de inicio](docs/capturas/inicio.png)

### Productos
![Pantalla de productos](docs/capturas/productos.png)

### Formulario de productos
![Formulario de productos](docs/capturas/formulario_producto.png)

### Registrar venta
![Pantalla de registrar venta](docs/capturas/registrar_venta.png)

### Historial de ventas
![Historial de ventas](docs/capturas/historial_ventas.png)

## 👨‍🏫 Conclusión

El desarrollo de esta aplicación permite aplicar los conocimientos adquiridos en Flutter y Dart para construir interfaces móviles, gestionar formularios, implementar navegación entre pantallas y administrar información mediante una base de datos SQLite.

Además, permite comprender la importancia de organizar el código mediante modelos, proveedores, componentes reutilizables y clases de acceso a datos, facilitando el mantenimiento y crecimiento de la aplicación.

---

**SENA – Centro de Gestión y Desarrollo Sostenible Surcolombiano**

**Programa:** Análisis y Desarrollo de Software

**Ficha:** 3410385

**Evidencia:** EA2 – Construcción de interfaces móviles con Flutter.
