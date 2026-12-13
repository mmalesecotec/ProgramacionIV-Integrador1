
# Catálogo Tecnológico

## 1. Descripción de la aplicación

Catálogo Tecnológico es una aplicación móvil desarrollada en Flutter que permite consultar productos tecnológicos, filtrarlos por categorías, agregarlos a un carrito y almacenar localmente el historial de compras.

## 2. Datos del autor

- Estudiante: Marco Vinicio Males Salas
- Usuario de GitHub: mmalesecotec
- Universidad: ECOTEC
- Asignatura: Programación IV - Aplicaciones Móviles
- Docente: Gregorio Cruz
- Actividad: Actividad Integradora
- Colaboradores:
  - wecheverria-ecotec
  - capizisaac (colaboración iniciada, aporte no concretado por incompatibilidad del SDK).

## 3. Capturas de la aplicación

### Pantalla principal y filtros por categorías

<img src="capturas/01_inicio.png" width="250" alt="Pantalla principal"> <img src="capturas/02_filtros.png" width="250" alt="Filtros por categorías">

### Detalle del producto y carrito de compras

<img src="capturas/03_detalle.png" width="250" alt="Detalle del producto"> <img src="capturas/04_carrito.png" width="250" alt="Carrito de compras">

### Historial y confirmación de compra

<img src="capturas/05_historial.png" width="250" alt="Historial de compras"> <img src="capturas/10_confirmar_compra.png" width="250" alt="Confirmación de compra">

### Modo claro y modo oscuro

<img src="capturas/06_modo_claro.png" width="250" alt="Modo claro"> <img src="capturas/07_modo_oscuro.png" width="250" alt="Modo oscuro">

### Carga de productos y vaciado del carrito

<img src="capturas/08_carga.png" width="250" alt="Carga de productos"> <img src="capturas/09_vaciar_carrito.png" width="250" alt="Vaciar carrito">

### Funcionamiento sin conexión a Internet

Cuando falla la conexión con la API DummyJSON, la aplicación muestra un mensaje de advertencia y conserva los productos locales, permitiendo continuar utilizando el catálogo.

<img src="capturas/11_error_conexion.png" width="250" alt="Error de conexión">

### Persistencia de datos y tema seleccionado

Mediante SharedPreferences se conserva el contenido del carrito y el tema seleccionado después de cerrar y volver a ejecutar la aplicación.

**Antes y después de reiniciar la aplicación:**

<img src="capturas/12_persistencia_antes.png" width="250" alt="Antes del reinicio"> <img src="capturas/13_persistencia_despues.png" width="250" alt="Después del reinicio">

## 4. Funcionalidades implementadas

- Visualización de productos tecnológicos.
- Filtros por categorías.
- Visualización del detalle de cada producto.
- Agregar y eliminar productos del carrito.
- Contador dinámico de productos en el carrito.
- Vaciado del carrito.
- Confirmación de compras.
- Historial de compras.
- Consumo de la API externa DummyJSON.
- Indicador de carga de productos externos.
- Mensaje de advertencia ante errores de conexión.
- Conservación de productos locales ante fallos de conexión.
- Almacenamiento local del carrito y del historial.
- Cambio entre modo claro y oscuro.
- Persistencia del tema seleccionado.
- Personalización del nombre e icono de la aplicación.

## 5. Tecnologías y paquetes utilizados

Tecnología o paquete | Aplicación en el proyecto |

Flutter : Desarrollo de la aplicación móvil 

Dart :Lenguaje de programación 

Provider :Administración del estado 

SharedPreferences :Almacenamiento local 

HTTP :Consumo de la API externa 

DummyJSON :Obtención de productos externos 

Flutter Launcher Icons :Personalización del icono 

Visual Studio Code :Editor de código 

Android Studio :Emulador de Android 

Git : Control de versiones 

GitHub :Repositorio y colaboración 

GitHub Desktop :Administración de commits y ramas 

## 6. Instrucciones para clonar y ejecutar el proyecto

### Requisitos

- Flutter SDK.
- Dart SDK.
- Visual Studio Code o Android Studio.
- Emulador Android o dispositivo físico.
- Git.

### Clonar el repositorio


git clone https://github.com/mmalesecotec/ProgramacionIV-Integrador1.git


### Ingresar a la carpeta del proyecto

cd ProgramacionIV-Integrador1


### Instalar las dependencias


flutter pub get


### Verificar los dispositivos disponibles


flutter devices


### Ejecutar la aplicación

flutter run


### Ejecutar las pruebas automatizadas


flutter test


### Analizar el código

flutter analyze


### Generar el archivo APK


flutter build apk --release


### Resultados de las verificaciones

- Flutter test: cuatro pruebas aprobadas.
- Flutter analyze: sin observaciones.
- Compilación del APK: exitosa.
- Instalación y ejecución del APK en el emulador: satisfactoria.

## 7. Investigación aplicada

### Tema de investigación

Persistencia de datos locales en aplicaciones móviles Flutter mediante SharedPreferences.

### Descripción

SharedPreferences permite almacenar información sencilla de forma local mediante claves y valores, sin necesidad de utilizar una base de datos externa.

En este proyecto se utilizó SharedPreferencesAsync para guardar información y recuperarla al iniciar nuevamente la aplicación.

### Aplicación en el proyecto

La investigación se aplicó en tres funcionalidades:

- Almacenamiento del carrito de compras.
- Almacenamiento del historial de compras.
- Almacenamiento del tema claro u oscuro seleccionado.

El carrito y el historial se almacenan mediante cadenas en formato JSON, mientras que la preferencia del tema se almacena mediante un valor booleano.

Se realizaron pruebas cerrando y ejecutando nuevamente la aplicación para comprobar que la información almacenada se conserva.

Esta funcionalidad permite mejorar la experiencia del usuario, evitando que pierda la información del carrito y sus preferencias al cerrar la aplicación.

### Fuentes de referencia

- Flutter. [Store key-value data on disk](https://docs.flutter.dev/cookbook/persistence/key-value).
- Pub.dev. [SharedPreferences](https://pub.dev/packages/shared_preferences).
- Dart. [dart:convert library](https://api.dart.dev/dart-convert/).


## 8. Colaboración

Durante el desarrollo del proyecto se utilizó GitHub para realizar aportes, revisar código y trabajar mediante ramas y Pull Requests.

### Aportes recibidos

El compañero wecheverria-ecotec realizó los siguientes aportes:

- Creación de un componente reutilizable para los filtros por categorías y mejoras de accesibilidad.
- Incorporación del contador dinámico del carrito y del indicador de carga de productos externos.
- Incorporación de pruebas automatizadas para los filtros por categorías.

Los aportes fueron revisados, probados en el emulador y posteriormente incorporados a la rama principal del proyecto.

[Pull Request recibido #3](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/pull/3)

### Aportes realizados

### Primera colaboración
Se colaboró en el proyecto BrisaEssencia-App del compañero wecheverria-ecotec, realizando los siguientes aportes:

- Implementación del almacenamiento local de reservas mediante SharedPreferences.
- Mejora de la ubicación del botón de reservas.
- Mejora de la distribución de las tarjetas de productos.

Cada aporte fue registrado mediante un commit independiente. Los cambios fueron probados en el emulador y enviados mediante un Pull Request desde la rama colaboracion-marco.

- [Repositorio BrisaEssencia-App](https://github.com/wecheverria-ecotec/BrisaEssencia-App)
- [Pull Request enviado #8](https://github.com/wecheverria-ecotec/BrisaEssencia-App/pull/8)

### Segunda colaboración

Se inició una segunda colaboración con el compañero capizisaac, propietario del proyecto rick-and-morty-flutter.

Se aceptó la invitación como colaborador y se clonó correctamente el repositorio mediante GitHub Desktop.

Al ejecutar flutter pub get, se presentó una incompatibilidad entre la versión de Dart instalada en nuestro equipo (3.12.2) y la versión requerida por el proyecto del compañero (^3.14.0).

Se decidió no actualizar el entorno de desarrollo para evitar posibles incompatibilidades con nuestro proyecto, debido a que se encuentra en la etapa final de entrega.

Por este motivo, no se concretó el segundo aporte de código. Las evidencias de esta dificultad técnica se incluyen en el informe final.

- [Repositorio rick-and-morty-flutter](https://github.com/capizisaac/rick-and-morty-flutter)


## 9. Declaración de uso de inteligencia artificial

Durante el desarrollo de la aplicación utilicé ChatGPT como herramienta de apoyo para la generación, modificación y explicación de código, resolución de errores, implementación de funcionalidades y elaboración de documentación.

Como estudiante participé en las decisiones del proyecto, seleccioné e incorporé el código proporcionado, realicé las pruebas de funcionamiento en el emulador y administré el repositorio mediante GitHub Desktop y GitHub.

También utilicé esta herramienta para comprender el funcionamiento de SharedPreferences y resolver dificultades técnicas durante el desarrollo.

La declaración completa y firmada se incluirá en el informe PDF de evidencias.

## 10. Enlaces del proyecto

- [Repositorio de GitHub](https://github.com/mmalesecotec/ProgramacionIV-Integrador1)
- [API DummyJSON](https://dummyjson.com/)
- [Versión publicada v1.0.0](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/releases/tag/v1.0.0)
- [Descargar APK para Android](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/releases/download/v1.0.0/app-release.apk)

El archivo APK fue generado, publicado en GitHub Releases e instalado correctamente en el emulador Android.
