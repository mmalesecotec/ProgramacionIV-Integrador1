
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo y el servicio de productos
import '../models/producto.dart';
import '../services/producto_service.dart';

// Importamos el widget de la tarjeta
import '../widgets/producto_card.dart';

// Clase que representa la pantalla de inicio
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Obtenemos la lista de productos
    final List<Producto> productos =
        ProductoService().obtenerProductos();

    return Scaffold(

      // Barra superior de la aplicación
      appBar: AppBar(
        title: const Text('Catálogo Tienda'),
      ),

      // Lista de productos
      body: ListView.builder(

        // Cantidad de productos
        itemCount: productos.length,

        // Mostramos una tarjeta por cada producto
        itemBuilder: (context, index) {
          return ProductoCard(
            producto: productos[index],
          );
        },
      ),
    );
  }
}
