// Importamos las librerías necesarias
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// Importamos los modelos
import '../models/producto.dart';
import '../models/pedido.dart';

// Servicio para el almacenamiento local
class AlmacenamientoService {

  final SharedPreferencesAsync preferencias =
      SharedPreferencesAsync();

  // Guarda el carrito y el historial de compras
  Future<void> guardarDatos(
    List<Producto> carrito,
    List<Pedido> historial,
  ) async {

    final datos = {
      'carrito': carrito.map((producto) => producto.toMap()).toList(),
      'historial': historial.map((pedido) => pedido.toMap()).toList(),
    };

    await preferencias.setString(
      'datos_tienda',
      jsonEncode(datos),
    );
  }

  // Recupera los datos almacenados
  Future<Map<String, dynamic>> cargarDatos() async {

    final datos = await preferencias.getString('datos_tienda');

    // Si no existen datos guardados, devolvemos listas vacías
    if (datos == null) {
      return {
        'carrito': <Producto>[],
        'historial': <Pedido>[],
      };
    }

    final mapa = jsonDecode(datos);

    return {
      'carrito': (mapa['carrito'] as List)
          .map((producto) => Producto.fromMap(producto))
          .toList(),

      'historial': (mapa['historial'] as List)
          .map((pedido) => Pedido.fromMap(pedido))
          .toList(),
    };
  }
}