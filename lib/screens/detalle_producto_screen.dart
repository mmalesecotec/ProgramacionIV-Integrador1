// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Pantalla encargada de mostrar el detalle del producto
class DetalleProductoScreen extends StatelessWidget {

  // Producto que recibe la pantalla
  final Producto producto;

  // Constructor de la pantalla
  const DetalleProductoScreen({
    super.key,
    required this.producto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barra superior con el nombre del producto
      appBar: AppBar(
        title: Text(producto.nombre),
      ),

      // Contenido de la pantalla
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Icono provisional del producto
            const Center(
              child: Icon(
                Icons.shopping_bag,
                size: 120,
              ),
            ),

            const SizedBox(height: 20),

            // Nombre del producto
            Text(
              producto.nombre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Descripción del producto
            Text(
              producto.descripcion,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 15),

            // Precio del producto
            Text(
              '\$${producto.precio.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}