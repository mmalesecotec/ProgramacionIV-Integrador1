// Importamos el modelo de producto
import 'producto.dart';

// Clase que representa un pedido realizado
class Pedido {

  // Atributos del pedido
  final int id;
  final DateTime fecha;
  final List<Producto> productos;
  final double total;

  // Constructor de la clase Pedido
  Pedido({
    required this.id,
    required this.fecha,
    required this.productos,
    required this.total,
  });
}