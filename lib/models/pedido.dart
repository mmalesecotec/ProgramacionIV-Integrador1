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
 
  // Convierte un pedido en datos para el almacenamiento local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fecha': fecha.toIso8601String(),
      'productos': productos.map((producto) => producto.toMap()).toList(),
      'total': total,
    };
  }

  // Recupera un pedido desde el almacenamiento local
  factory Pedido.fromMap(Map<String, dynamic> map) {
    return Pedido(
      id: map['id'],
      fecha: DateTime.parse(map['fecha']),
      productos: (map['productos'] as List)
          .map((producto) => Producto.fromMap(producto))
          .toList(),
      total: (map['total'] as num).toDouble(),
    );
  } 
}