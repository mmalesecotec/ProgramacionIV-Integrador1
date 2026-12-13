// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Administramos el tema de la aplicación
class ThemeProvider extends ChangeNotifier {

  // La aplicación inicia en modo claro
  bool _modoOscuro = false;

  // Consultamos el tema actual
  bool get modoOscuro => _modoOscuro;

  // Cambiamos entre modo claro y oscuro
  void cambiarTema() {
    _modoOscuro = !_modoOscuro;
    notifyListeners();
  }
}