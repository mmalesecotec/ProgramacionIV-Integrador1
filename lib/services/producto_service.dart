// Librerías para consumir la API y convertir datos JSON
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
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
   // Método para obtener productos desde DummyJSON
  Future<List<Producto>> obtenerProductosApi() async {
    List<Producto> productos = [];

    // Categorías tecnológicas que consultaremos
    List<String> categorias = [
      'laptops',
      'mobile-accessories',
      'smartphones',
    ];

    for (String categoria in categorias) {
      try {
        // Dirección de la API
        final url = Uri.parse(
          'https://dummyjson.com/products/category/$categoria?limit=5',
        );

        // Realizamos la solicitud HTTP
        final respuesta = await http.get(url).timeout(
          const Duration(seconds: 5),
        );

        // Verificamos que la solicitud sea exitosa
        if (respuesta.statusCode == 200) {
          final datos = jsonDecode(respuesta.body);

          // Convertimos los datos JSON en productos
          for (var item in datos['products']) {
            productos.add(Producto.fromJson(item));
          }
        }
      } catch (e) {
        // Controlamos los errores de conexión
        debugPrint('Error al obtener productos: $e');
      }
    }

    return productos;
  } 
}
