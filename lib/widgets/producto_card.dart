
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Widget encargado de mostrar la tarjeta de un producto
class ProductoCard extends StatelessWidget {

  // Producto que recibirá la tarjeta
  final Producto producto;

  // Constructor del widget
  const ProductoCard({
    super.key,
    required this.producto,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(

        // Icono provisional del producto
        leading: const Icon(Icons.shopping_bag),

        // Nombre del producto
        title: Text(producto.nombre),

        // Descripción del producto
        subtitle: Text(producto.descripcion),

        // Precio del producto con dos decimales
        trailing: Text(
          '\$${producto.precio.toStringAsFixed(2)}',
        ),
      ),
    );
  }
}
