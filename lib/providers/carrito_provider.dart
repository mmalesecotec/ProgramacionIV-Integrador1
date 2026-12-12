
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos el modelo de pedido
import '../models/pedido.dart';

// Importamos el servicio de almacenamiento local
import '../services/almacenamiento_service.dart';

// Clase encargada de administrar el carrito de compras
class CarritoProvider extends ChangeNotifier {

  // Lista que almacena los productos agregados al carrito
  final List<Producto> _productos = [];

  // Lista que almacena los pedidos realizados
  final List<Pedido> _pedidos = [];

  // Servicio encargado del almacenamiento local
  final AlmacenamientoService _almacenamiento =
      AlmacenamientoService();

  // Permite guardar los datos de forma ordenada
  Future<void> _guardadoPendiente = Future.value();

  // Guarda el carrito y el historial de compras
  Future<void> guardarDatos() {
    final carrito = List<Producto>.from(_productos);
    final historial = List<Pedido>.from(_pedidos);

    _guardadoPendiente = _guardadoPendiente.then((_) async {
      try {
        await _almacenamiento.guardarDatos(carrito, historial);
      } catch (error) {
        debugPrint('Error al guardar los datos: $error');
      }
    });

    return _guardadoPendiente;
  }

  // Recupera el carrito y el historial almacenados
  Future<void> cargarDatos() async {
    final datos = await _almacenamiento.cargarDatos();

    _productos.clear();
    _productos.addAll(datos['carrito'] as List<Producto>);

    _pedidos.clear();
    _pedidos.addAll(datos['historial'] as List<Pedido>);

    notifyListeners();
  }

  // Permite consultar el historial de compras
  List<Pedido> get pedidos => _pedidos;

  // Permite obtener los productos del carrito
  List<Producto> get productos => _productos;

  // Método para agregar un producto al carrito
  void agregarProducto(Producto producto) {
    _productos.add(producto);
    guardarDatos();
    notifyListeners();
  }

  // Método para eliminar un producto del carrito
  void eliminarProducto(Producto producto) {
    _productos.remove(producto);
    guardarDatos();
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
    guardarDatos();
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
