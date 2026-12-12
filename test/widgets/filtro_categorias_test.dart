import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:programacioniv_integrador1/widgets/filtro_categorias.dart';

void main() {
  testWidgets(
    'FiltroCategorias renderiza opciones, marca seleccion y emite callback',
    (tester) async {
      String seleccionada = 'Todos';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FiltroCategorias(
              categorias: const ['Todos', 'Computadoras', 'Accesorios', 'Otros'],
              categoriaSeleccionada: seleccionada,
              onCategoriaSeleccionada: (nueva) {
                seleccionada = nueva;
              },
            ),
          ),
        ),
      );

      expect(find.text('Todos'), findsOneWidget);
      expect(find.text('Computadoras'), findsOneWidget);
      expect(find.text('Accesorios'), findsOneWidget);
      expect(find.text('Otros'), findsOneWidget);

      final chipTodos = tester.widget<ChoiceChip>(
        find.widgetWithText(ChoiceChip, 'Todos'),
      );
      expect(chipTodos.selected, isTrue);

      final semantics = tester.getSemantics(find.byType(FiltroCategorias));
      expect(semantics.label, contains('Filtro de categorías de productos'));

      await tester.tap(find.text('Computadoras'));
      await tester.pump();

      expect(seleccionada, 'Computadoras');
    },
  );
}
