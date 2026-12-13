import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import '../models/producto.dart';
import '../providers/carrito_provider.dart';
import '../providers/theme_provider.dart';
import '../services/producto_service.dart';
import '../widgets/filtro_categorias.dart';
import '../widgets/producto_card.dart';
import 'carrito_screen.dart';
import 'historial_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String categoriaSeleccionada = 'Todos';
  bool cargandoApi = false;
  bool errorApi = false;
  bool mostrarFiltros = true;

  final List<String> categorias = [
    'Todos',
    'Computadoras',
    'Accesorios',
    'Otros',
  ];

  final List<Producto> productos =
      ProductoService().obtenerProductos();

  @override
  void initState() {
    super.initState();
    cargarProductosApi();
  }

  Future<void> cargarProductosApi() async {
    setState(() {
      cargandoApi = true;
      errorApi = false;
    });

    try {
      final productosApi =
          await ProductoService().obtenerProductosApi();

      if (!mounted) return;

      setState(() {
        if (productosApi.isEmpty) {
          errorApi = true;
        } else {
          productos.addAll(productosApi);
        }
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          errorApi = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          cargandoApi = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Producto> productosFiltrados =
        categoriaSeleccionada == 'Todos'
            ? productos
            : productos
                .where((producto) =>
                    producto.categoria == categoriaSeleccionada)
                .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo Tecnológico'),
        actions: [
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
          if (cargandoApi)
            const LinearProgressIndicator(minHeight: 2),
          if (errorApi)
            const Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(Icons.wifi_off, color: Colors.orange),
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
          FiltroCategorias(
            categorias: categorias,
            categoriaSeleccionada: categoriaSeleccionada,
            visible: mostrarFiltros,
            onCategoriaSeleccionada: (categoria) {
              setState(() {
                categoriaSeleccionada = categoria;
              });
            },
          ),
          Expanded(
            child: NotificationListener<UserScrollNotification>(
              onNotification: (notification) {
                if (notification.direction == ScrollDirection.reverse &&
                    mostrarFiltros) {
                  setState(() => mostrarFiltros = false);
                } else if (notification.direction == ScrollDirection.forward &&
                    !mostrarFiltros) {
                  setState(() => mostrarFiltros = true);
                }
                return false;
              },
              child: GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: productosFiltrados.length,
                itemBuilder: (context, index) {
                  return ProductoCard(
                    producto: productosFiltrados[index],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}