// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos la dependencia Provider
import 'package:provider/provider.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos el administrador del carrito
import '../providers/carrito_provider.dart';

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

      body: Padding(
        padding: const EdgeInsets.all(16),

        // Permite desplazar el contenido si la descripción es larga
        child: SingleChildScrollView(
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

                        // Imagen local o externa del producto
            Center(
              child: producto.imagen.startsWith('https://')
                  ? Image.network(
                      producto.imagen,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.image_not_supported,
                          size: 100,
                          color: Colors.grey,
                        );
                      },
                    )
                  : Image.asset(
                      producto.imagen,
                      height: 200,
                      fit: BoxFit.contain,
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

            const SizedBox(height: 20),

            // Precio del producto
            Text(
              '\$${producto.precio.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Botón para agregar el producto al carrito
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Agregar al carrito'),

                onPressed: () {

                  // Agregamos el producto al carrito
                  context.read<CarritoProvider>()
                      .agregarProducto(producto);

                  // Mostramos un mensaje de confirmación
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Producto agregado al carrito'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}