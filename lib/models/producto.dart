
// Clase que representa un producto de la tienda
class Producto {

  // Atributos del producto
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagen;

  // Constructor de la clase Producto
  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagen,
  });
}