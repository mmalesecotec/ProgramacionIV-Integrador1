// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos el servicio de productos
import '../services/producto_service.dart';

// Importamos la tarjeta de producto
import '../widgets/producto_card.dart';

// Importamos la pantalla del carrito de compras
import 'carrito_screen.dart';

// Pantalla principal del catálogo de productos
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Obtenemos la lista de productos desde el servicio
    final List<Producto> productos =
        ProductoService().obtenerProductos();

    return Scaffold(

      // Barra superior de la aplicación
      appBar: AppBar(
        title: const Text('Catálogo Tienda'),

        // Botón para acceder al carrito de compras
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),

            onPressed: () {

              // Abrimos la pantalla del carrito
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CarritoScreen(),
                ),
              );
            },
          ),
        ],
      ),

      // Mostramos los productos en una cuadrícula
body: GridView.builder(

  // Espacio alrededor del catálogo
  padding: const EdgeInsets.all(10),

  // Configuración de la cuadrícula
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(

    // Cantidad de columnas
    crossAxisCount: 2,

    // Separación horizontal
    crossAxisSpacing: 10,

    // Separación vertical
    mainAxisSpacing: 10,

    // Proporción de las tarjetas
    childAspectRatio: 0.8,
  ),

  // Cantidad de productos disponibles
  itemCount: productos.length,

  // Construimos una tarjeta para cada producto
  itemBuilder: (context, index) {
    return ProductoCard(
      producto: productos[index],
    );
  },
),
    );
  }
}