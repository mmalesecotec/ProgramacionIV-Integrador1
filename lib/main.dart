
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos la dependencia Provider
import 'package:provider/provider.dart';

// Importamos el administrador del carrito
import 'providers/carrito_provider.dart';

// Importamos el administrador del tema
import 'providers/theme_provider.dart';

// Importamos nuestra pantalla de inicio
import 'screens/home_screen.dart';



// Función principal de la aplicación
Future<void> main() async {

  // Inicializamos los componentes de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Creamos el administrador del carrito
  final carritoProvider = CarritoProvider();

  // Recuperamos el carrito y el historial almacenados
  await carritoProvider.cargarDatos();

  // Creamos el administrador del tema
  final themeProvider = ThemeProvider();

  // Recuperamos el tema almacenado
  await themeProvider.cargarTema();

  runApp(
    // Compartimos el carrito y el tema con toda la aplicación
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: carritoProvider),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: const MyApp(),
    ),
  );
}

// Clase principal de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Nombre de la aplicación
      title: 'Catálogo Tecnológico',

      // Ocultamos la etiqueta DEBUG
      debugShowCheckedModeBanner: false,

      // Configuramos el modo claro
      theme: ThemeData.light(),

      // Configuramos el modo oscuro
      darkTheme: ThemeData.dark(),

      // Aplicamos el tema seleccionado
      themeMode: context.watch<ThemeProvider>().modoOscuro
          ? ThemeMode.dark
          : ThemeMode.light,

      // Establecemos la pantalla de inicio
      home: const HomeScreen(),
    );
  }
}
