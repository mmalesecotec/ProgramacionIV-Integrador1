// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Clase encargada de administrar el carrito de compras
class CarritoProvider extends ChangeNotifier {

  // Lista que almacena los productos agregados al carrito
  final List<Producto> _productos = [];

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
}