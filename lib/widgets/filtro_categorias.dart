import 'package:flutter/material.dart';

class FiltroCategorias extends StatelessWidget {
  final List<String> categorias;
  final String categoriaSeleccionada;
  final ValueChanged<String> onCategoriaSeleccionada;
  final bool visible;

  const FiltroCategorias({
    super.key,
    required this.categorias,
    required this.categoriaSeleccionada,
    required this.onCategoriaSeleccionada,
    this.visible = true,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      child: visible
          ? SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                itemCount: categorias.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final categoria = categorias[index];
                  final seleccionada = categoriaSeleccionada == categoria;

                  return ChoiceChip(
                    label: Text(categoria),
                    selected: seleccionada,
                    onSelected: (_) => onCategoriaSeleccionada(categoria),
                  );
                },
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}