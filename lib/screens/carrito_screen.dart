// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos la dependencia Provider
import 'package:provider/provider.dart';

// Importamos el administrador del carrito
import '../providers/carrito_provider.dart';

// Pantalla encargada de mostrar el carrito de compras
class CarritoScreen extends StatelessWidget {
  const CarritoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos la información del carrito
    final carrito = context.watch<CarritoProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Carrito de compras')),

      body: Column(
        children: [
          // Mostramos los productos agregados al carrito
          Expanded(
            child: carrito.productos.isEmpty
                // Mensaje cuando el carrito está vacío
                ? const Center(child: Text('El carrito está vacío'))
                // Lista de productos del carrito
                : ListView.builder(
                    itemCount: carrito.productos.length,
                    itemBuilder: (context, index) {
                      // Obtenemos el producto de la lista
                      final producto = carrito.productos[index];

                      return Card(
                        child: ListTile(
                                                    // Imagen local o externa del producto
                          leading: producto.imagen.startsWith('https://')
                              ? Image.network(
                                  producto.imagen,
                                  width: 50,
                                  height: 50,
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
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.contain,
                                ),

                          // Nombre del producto
                          title: Text(producto.nombre),

                          // Precio del producto
                          subtitle: Text(
                            '\$${producto.precio.toStringAsFixed(2)}',
                          ),

                          // Botón para eliminar el producto
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              carrito.eliminarProducto(producto);
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          const Divider(),

          // Mostramos el total de la compra
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total: \$${carrito.total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          // Botón para eliminar todos los productos
          ElevatedButton(
            onPressed: carrito.productos.isEmpty
                ? null
                : () {
                    carrito.vaciarCarrito();
                  },
            child: const Text('Vaciar carrito'),
          ),
          // Botón para finalizar la compra
          ElevatedButton.icon(
            icon: const Icon(Icons.shopping_cart_checkout),
            label: const Text('Finalizar compra'),
            onPressed: carrito.productos.isEmpty
                ? null
                : () {
                    // Mostramos la ventana de confirmación
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return AlertDialog(
                          title: const Text('Confirmar compra'),
                          content: Text(
                            '¿Desea finalizar la compra por un total de '
                            '\$${carrito.total.toStringAsFixed(2)}?',
                          ),
                          actions: [
                            // Botón para cancelar la compra
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                              },
                              child: const Text('Cancelar'),
                            ),

                            // Botón para confirmar la compra
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);

                                // Registramos el pedido y vaciamos el carrito
                                carrito.finalizarCompra();

                                // Mostramos un mensaje de confirmación
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      '¡Compra realizada correctamente!',
                                    ),
                                  ),
                                );
                              },
                              child: const Text('Confirmar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
