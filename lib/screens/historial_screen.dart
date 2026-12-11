// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos la dependencia Provider
import 'package:provider/provider.dart';

// Importamos el administrador del carrito
import '../providers/carrito_provider.dart';

// Pantalla encargada de mostrar el historial de compras
class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Obtenemos los pedidos realizados
    final carrito = context.watch<CarritoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de compras'),
      ),

      // Verificamos si existen compras realizadas
      body: carrito.pedidos.isEmpty
          ? const Center(
              child: Text('No existen compras realizadas'),
            )

          // Mostramos la lista de pedidos
          : ListView.builder(
              itemCount: carrito.pedidos.length,
              itemBuilder: (context, index) {

                // Obtenemos el pedido
                final pedido = carrito.pedidos[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Número del pedido
                        Text(
                          'Pedido N.º ${pedido.id}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Fecha y hora de la compra
                        Text(
                          'Fecha: ${pedido.fecha.day}/'
                          '${pedido.fecha.month}/'
                          '${pedido.fecha.year} - '
                          '${pedido.fecha.hour}:'
                          '${pedido.fecha.minute.toString().padLeft(2, '0')}',
                        ),

                        const Divider(),

                        // Mostramos los productos comprados
                        for (final producto in pedido.productos)
                          ListTile(
                                                        // Imagen local o externa del producto
                            leading: producto.imagen.startsWith('https://')
                                ? Image.network(
                                    producto.imagen,
                                    width: 45,
                                    height: 45,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.image_not_supported,
                                        size: 45,
                                        color: Colors.grey,
                                      );
                                    },
                                  )
                                : Image.asset(
                                    producto.imagen,
                                    width: 45,
                                    height: 45,
                                    fit: BoxFit.contain,
                                  ),
                            title: Text(producto.nombre),
                            trailing: Text(
                              '\$${producto.precio.toStringAsFixed(2)}',
                            ),
                          ),

                        const Divider(),

                        // Total del pedido
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Total: \$${pedido.total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}