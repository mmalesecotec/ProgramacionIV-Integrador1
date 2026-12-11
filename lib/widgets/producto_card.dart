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

      // Elevación de la tarjeta
      elevation: 3,

      child: Padding(
        padding: const EdgeInsets.all(10),

        // Distribuimos los elementos verticalmente
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

                        // Imagen local o externa del producto
            Expanded(
              child: producto.imagen.startsWith('https://')
                  ? Image.network(
                      producto.imagen,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        );
                      },
                    )
                  : Image.asset(
                      producto.imagen,
                      fit: BoxFit.contain,
                    ),
            ),

            const SizedBox(height: 8),

            // Nombre del producto
            Text(
              producto.nombre,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            // Precio del producto
            Text(
              '\$${producto.precio.toStringAsFixed(2)}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Botón para abrir el detalle del producto
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetalleProductoScreen(
                      producto: producto,
                    ),
                  ),
                );
              },
              child: const Text('Ver detalle'),
            ),
          ],
        ),
      ),
    );
  }
}