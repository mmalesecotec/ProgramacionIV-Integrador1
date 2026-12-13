
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos Provider para leer el estado del carrito
import 'package:provider/provider.dart';

// Importamos el modelo de producto
import '../models/producto.dart';

// Importamos el administrador del carrito
import '../providers/carrito_provider.dart';

// Importamos el administrador del tema
import '../providers/theme_provider.dart';

// Importamos el servicio de productos
import '../services/producto_service.dart';

// Importamos el filtro reutilizable de categorías
import '../widgets/filtro_categorias.dart';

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

  // Estado de carga de la API externa
  bool cargandoApi = false;

  // Estado de error de la API externa
  bool errorApi = false;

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
    setState(() {
      cargandoApi = true;
      errorApi = false;
    });

    try {
      final productosApi =
          await ProductoService().obtenerProductosApi();

      // Verificamos que la pantalla continúe activa
      if (!mounted) return;

      setState(() {
        // Verificamos si se recibieron productos externos
        if (productosApi.isEmpty) {
          errorApi = true;
        } else {
          // Agregamos los productos externos al catálogo
          productos.addAll(productosApi);
        }
      });
    } catch (_) {
      // Mostramos un aviso si falla la carga
      if (mounted) {
        setState(() {
          errorApi = true;
        });
      }
    } finally {
      // Finalizamos el estado de carga
      if (mounted) {
        setState(() {
          cargandoApi = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Filtramos los productos según la categoría seleccionada
    final List<Producto> productosFiltrados =
        categoriaSeleccionada == 'Todos'
            ? productos
            : productos
                .where((producto) =>
                    producto.categoria == categoriaSeleccionada)
                .toList();

    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(
        title: const Text('Catálogo Tecnológico'),

        // Botones de navegación rápida en la barra superior
        actions: [
          // Botón para cambiar el tema de la aplicación
          IconButton(
            icon: Icon(
              context.watch<ThemeProvider>().modoOscuro
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: 'Cambiar tema',
            onPressed: () {
              context.read<ThemeProvider>().cambiarTema();
            },
          ),

          // Botón para acceder al historial de compras
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Historial de compras',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HistorialScreen(),
                ),
              );
            },
          ),

          // Botón con contador dinámico de productos en el carrito
          Consumer<CarritoProvider>(
            builder: (context, carrito, _) {
              return IconButton(
                tooltip: 'Carrito de compras',
                icon: Badge(
                  isLabelVisible: carrito.cantidad > 0,
                  label: Text('${carrito.cantidad}'),
                  child: const Icon(Icons.shopping_cart),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CarritoScreen(),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // Indicador de carga de productos externos
          if (cargandoApi)
            const LinearProgressIndicator(minHeight: 2),

          // Aviso cuando no se pueden cargar los productos externos
          if (errorApi)
            const Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(
                    Icons.wifi_off,
                    color: Colors.orange,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'No se pudieron cargar los productos externos. '
                      'Se muestran los productos locales.',
                    ),
                  ),
                ],
              ),
            ),

          // Filtros por categorías
          FiltroCategorias(
            categorias: categorias,
            categoriaSeleccionada: categoriaSeleccionada,
            onCategoriaSeleccionada: (categoria) {
              setState(() {
                categoriaSeleccionada = categoria;
              });
            },
          ),

          // Mostramos los productos filtrados
          Expanded(
            child: GridView.builder(
              // Espacio alrededor del catálogo
              padding: const EdgeInsets.all(10),

              // Configuración de la cuadrícula
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),

              // Cantidad de productos filtrados
              itemCount: productosFiltrados.length,

              // Construimos una tarjeta para cada producto
              itemBuilder: (context, index) {
                return ProductoCard(
                  producto: productosFiltrados[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
