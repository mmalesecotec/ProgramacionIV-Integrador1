
// Importamos los componentes de Flutter
import 'package:flutter/material.dart';

// Importamos SharedPreferences
import 'package:shared_preferences/shared_preferences.dart';

// Administramos el tema de la aplicación
class ThemeProvider extends ChangeNotifier {

  // La aplicación inicia en modo claro por defecto
  bool _modoOscuro = false;

  // Creamos el administrador de preferencias
  final SharedPreferencesAsync _preferencias =
      SharedPreferencesAsync();

  // Consultamos el tema actual
  bool get modoOscuro => _modoOscuro;

  // Recuperamos el tema almacenado
  Future<void> cargarTema() async {
    _modoOscuro =
        await _preferencias.getBool('modoOscuro') ?? false;

    notifyListeners();
  }

  // Cambiamos y guardamos el tema seleccionado
  Future<void> cambiarTema() async {
    _modoOscuro = !_modoOscuro;

    notifyListeners();

    await _preferencias.setBool('modoOscuro', _modoOscuro);
  }
}
