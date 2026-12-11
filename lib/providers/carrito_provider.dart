// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';
// Importamos el modelo de pedido
import '../models/pedido.dart';

// Clase encargada de administrar el carrito de compras
class CarritoProvider extends ChangeNotifier {
  // Lista que almacena los productos agregados al carrito
  final List<Producto> _productos = [];
  // Lista que almacena los pedidos realizados
  final List<Pedido> _pedidos = [];

  // Permite consultar el historial de compras
  List<Pedido> get pedidos => _pedidos;

  // Permite obtener los productos del carrito
  List<Producto> get productos => _productos;

  // Método para agregar un producto al carrito
  void agregarProducto(Producto producto) {
    _productos.add(producto);
    notifyListeners();
  }

  // Método para eliminar un producto del carrito
  void eliminarProducto(Producto producto) {
    _productos.remove(producto);
    notifyListeners();
  }

  // Método para calcular el precio total de la compra
  double get total {
    double suma = 0;

    for (Producto producto in _productos) {
      suma += producto.precio;
    }

    return suma;
  }

  // Permite conocer la cantidad de productos del carrito
  int get cantidad => _productos.length;

  // Método para vaciar el carrito de compras
  void vaciarCarrito() {
    _productos.clear();
    notifyListeners();
  }

  // Método para registrar una compra
  void finalizarCompra() {
    // Verificamos que el carrito tenga productos
    if (_productos.isEmpty) {
      return;
    }

    // Creamos un nuevo pedido
    final pedido = Pedido(
      id: _pedidos.length + 1,
      fecha: DateTime.now(),
      productos: List<Producto>.from(_productos),
      total: total,
    );

    // Guardamos el pedido en el historial
    _pedidos.insert(0, pedido);

    // Vaciamos el carrito de compras
    vaciarCarrito();
  }
}
