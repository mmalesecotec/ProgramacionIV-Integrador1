
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos nuestra pantalla de inicio
import 'screens/home_screen.dart';

// Función principal de la aplicación
void main() {
  runApp(const MyApp());
}

// Clase principal de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Nombre de la aplicación
      title: 'Catálogo Tienda',

      // Ocultamos la etiqueta DEBUG
      debugShowCheckedModeBanner: false,

      // Establecemos la pantalla de inicio
      home: const HomeScreen(),
    );
  }
}
