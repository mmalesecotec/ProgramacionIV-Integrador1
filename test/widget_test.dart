
// Importamos las herramientas para realizar pruebas
import 'package:flutter_test/flutter_test.dart';

// Importamos el servicio de productos
import 'package:programacioniv_integrador1/services/producto_service.dart';

void main() {
  // Comprobamos que existen los productos locales
  test('Verificar productos del catalogo local', () {
    final productos = ProductoService().obtenerProductos();

    expect(productos.length, 4);
  });

  // Comprobamos el filtro de computadoras
  test('Verificar categoria de computadoras', () {
    final productos = ProductoService().obtenerProductos();

    final computadoras = productos.where(
      (producto) => producto.categoria == 'Computadoras',
    );

    expect(computadoras, isNotEmpty);
  });

  // Comprobamos el filtro de accesorios
  test('Verificar categoria de accesorios', () {
    final productos = ProductoService().obtenerProductos();

    final accesorios = productos.where(
      (producto) => producto.categoria == 'Accesorios',
    );

    expect(accesorios, isNotEmpty);
  });
}
