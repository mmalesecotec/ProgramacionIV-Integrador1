// Importamos el modelo de producto
import '../models/producto.dart';

// Clase encargada de proporcionar los productos
class ProductoService {

  // Método que devuelve una lista de productos
  List<Producto> obtenerProductos() {
    return [
      Producto(
        id: 1,
        nombre: 'Laptop',
        descripcion: 'Computadora portátil',
        precio: 650.00,
        imagen: 'assets/images/laptop.jpg',
        categoria: 'Computadoras',
      ),
      Producto(
        id: 2,
        nombre: 'Mouse',
        descripcion: 'Mouse inalámbrico',
        precio: 15.00,
        imagen: 'assets/images/mouse.jpg',
        categoria: 'Accesorios',
      ),
      Producto(
        id: 3,
        nombre: 'Teclado',
        descripcion: 'Teclado USB',
        precio: 25.00,
        imagen: 'assets/images/teclado.jpg',
        categoria: 'Accesorios',
      ),
      Producto(
        id: 4,
        nombre: 'Monitor',
        descripcion: 'Monitor de 24 pulgadas',
        precio: 150.00,
        imagen: 'assets/images/monitor.jpg',
        categoria: 'Otros',
      ),
    ];
  }
}
