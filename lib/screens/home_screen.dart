// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos la dependencia Provider
import 'package:provider/provider.dart';

// Importamos el administrador del carrito
import '../providers/carrito_provider.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos el servicio de productos
import '../services/producto_service.dart';

// Importamos la tarjeta de producto
import '../widgets/producto_card.dart';

// Importamos la pantalla del carrito de compras
import 'carrito_screen.dart';

// Importamos la pantalla del historial de compras
import 'historial_screen.dart';

// Pantalla principal del catálogo de productos
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Categoría seleccionada inicialmente
  String categoriaSeleccionada = 'Todos';

  // Categorías disponibles
  final List<String> categorias = [
    'Todos',
    'Computadoras',
    'Accesorios',
    'Otros',
  ];
    // Cargamos inicialmente los productos locales
  final List<Producto> productos =
      ProductoService().obtenerProductos();

  // Método que se ejecuta al iniciar la pantalla
  @override
  void initState() {
    super.initState();
    cargarProductosApi();
  }

  // Obtenemos los productos externos de DummyJSON
  Future<void> cargarProductosApi() async {
    final productosApi =
        await ProductoService().obtenerProductosApi();

    // Verificamos que la pantalla continúe activa
    if (!mounted) return;

    // Agregamos los productos externos al catálogo
    setState(() {
      productos.addAll(productosApi);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Cantidad de productos que hay en el carrito
    final int cantidadCarrito = context.watch<CarritoProvider>().cantidad;

    // Filtramos los productos según la categoría seleccionada
    final List<Producto> productosFiltrados = categoriaSeleccionada == 'Todos'
        ? productos
        : productos
              .where((producto) => producto.categoria == categoriaSeleccionada)
              .toList();

    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(
        title: const Text('Catálogo Tienda'),

        // Botón para acceder al carrito de compras
        actions: [
          // Botón para acceder al historial de compras
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Historial de compras',
            onPressed: () {
              // Abrimos la pantalla del historial
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HistorialScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Carrito de compras',
            // Mostramos la cantidad de productos solo si el carrito tiene elementos
            icon: Badge(
              isLabelVisible: cantidadCarrito > 0,
              label: Text('$cantidadCarrito'),
              child: const Icon(Icons.shopping_cart),
            ),

            onPressed: () {
              // Abrimos la pantalla del carrito
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CarritoScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // Filtros por categorías
          Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 8,
              childAspectRatio: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              children: categorias.map((categoria) {
                return ChoiceChip(
                  label: Center(child: Text(categoria)),
                  padding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  showCheckmark: false,
                  selected: categoriaSeleccionada == categoria,
                  onSelected: (seleccionado) {
                    setState(() {
                      categoriaSeleccionada = categoria;
                    });
                  },
                );
              }).toList(),
            ),
          ),

          // Mostramos los productos filtrados
          Expanded(
            child: GridView.builder(
              // Espacio alrededor del catálogo
              padding: const EdgeInsets.all(10),

              // Configuración de la cuadrícula
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),

              // Cantidad de productos filtrados
              itemCount: productosFiltrados.length,

              // Construimos una tarjeta para cada producto
              itemBuilder: (context, index) {
                return ProductoCard(producto: productosFiltrados[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
