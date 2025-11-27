import 'dart:convert';
import '../models/producto.dart';
import 'api.dart';
import '../utils/session.dart';

class ProductosService {
  // =======================================================
  // Obtener TODOS los productos
  // /api/productos/
  // =======================================================
  static Future<List<Producto>> obtenerTodos() async {
    final token = await Session.getToken();

    final response = await Api.get("productos/", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data is! List) return [];

      return data.map<Producto>((p) => Producto.fromJson(p)).toList();
    } else {
      throw Exception("Error obteniendo todos los productos");
    }
  }

  // =======================================================
  // Obtener productos filtrados por categoría
  // /api/productos/?categoria=ID
  // =======================================================
  static Future<List<Producto>> obtenerPorCategoria(int categoriaId) async {
    final token = await Session.getToken();

    final response =
        await Api.get("productos/?categoria=$categoriaId", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data is! List) return [];

      return data.map<Producto>((p) => Producto.fromJson(p)).toList();
    } else {
      throw Exception("Error obteniendo productos por categoría");
    }
  }

  // =======================================================
  // Obtener detalle de un producto
  // /api/productos/ID/
  // =======================================================
  static Future<Producto> obtenerDetalle(int id) async {
    final token = await Session.getToken();

    final response = await Api.get("productos/$id/", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return Producto.fromJson(data);
    } else {
      throw Exception("Error obteniendo detalle del producto");
    }
  }
}
