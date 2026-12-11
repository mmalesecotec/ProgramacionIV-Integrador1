// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos la pantalla de detalle del producto
import '../screens/detalle_producto_screen.dart';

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

        // Imagen del producto
leading: Image.asset(
  producto.imagen,
  width: 60,
  height: 60,
  fit: BoxFit.contain,
),

        // Nombre del producto
        title: Text(producto.nombre),

        // Descripción del producto
        subtitle: Text(producto.descripcion),

        // Precio del producto
        trailing: Text(
          '\$${producto.precio.toStringAsFixed(2)}',
        ),

        // Al presionar la tarjeta se abre el detalle
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleProductoScreen(
                producto: producto,
              ),
            ),
          );
        },
      ),
    );
  }
}