import 'dart:convert';
import '../models/categoria.dart';
import 'api.dart';
import '../utils/session.dart';

class CategoriasService {
  static Future<List<Categoria>> obtenerCategorias() async {
    final token = await Session.getToken();
    final response = await Api.get("categorias/", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // 🔥 Django devuelve una lista DIRECTA
      return (data as List)
          .map((item) => Categoria.fromJson(item))
          .toList();
    } else {
      throw Exception("Error obteniendo categorías");
    }
  }
}
