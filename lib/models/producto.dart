
// Clase que representa un producto de la tienda
class Producto {

  // Atributos del producto
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagen;
  final String categoria;

  // Constructor de la clase Producto
  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagen,
    required this.categoria,
  });
    // Convierte los datos JSON de la API en un producto
  factory Producto.fromJson(Map<String, dynamic> json) {
    // Adaptamos las categorías de la API a nuestro catálogo
    String categoria;

    switch (json['category']) {
      case 'laptops':
        categoria = 'Computadoras';
        break;
      case 'mobile-accessories':
        categoria = 'Accesorios';
        break;
      default:
        categoria = 'Otros';
    }

    return Producto(
      id: 1000 + (json['id'] as int),
      nombre: json['title'],
      descripcion: json['description'],
      precio: (json['price'] as num).toDouble(),
      imagen: json['thumbnail'],
      categoria: categoria,
    );
  }
}