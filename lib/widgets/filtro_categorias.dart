import 'package:flutter/material.dart';

/// Widget reutilizable y accesible para filtrar productos por categoría.
class FiltroCategorias extends StatelessWidget {
  const FiltroCategorias({
    super.key,
    required this.categorias,
    required this.categoriaSeleccionada,
    required this.onCategoriaSeleccionada,
  });

  final List<String> categorias;
  final String categoriaSeleccionada;
  final ValueChanged<String> onCategoriaSeleccionada;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: 'Filtro de categorías de productos',
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 8,
          childAspectRatio: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: categorias.map((categoria) {
            final seleccionada = categoriaSeleccionada == categoria;
            return ChoiceChip(
              label: Center(child: Text(categoria)),
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              showCheckmark: false,
              selected: seleccionada,
              onSelected: (_) => onCategoriaSeleccionada(categoria),
            );
          }).toList(),
        ),
      ),
    );
  }
}
