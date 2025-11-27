import 'dart:convert';
import 'package:morning_sun_cafe/services/api.dart';
import 'package:morning_sun_cafe/utils/session.dart';
import 'package:morning_sun_cafe/models/carrito_item.dart';
import 'package:flutter/foundation.dart';

class CarritoService {
  // ============================
  // Obtener carrito completo
  // ============================
  static Future<List<CarritoItem>> obtenerCarrito() async {
    final token = await Session.getToken();
    final response = await Api.get("carrito/", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data["items"] as List)
          .map((item) => CarritoItem.fromJson(item))
          .toList();
    }

    return [];
  }

  // ============================
  // Agregar producto al carrito
  // ============================
  static Future<bool> agregarProducto(int productoId) async {
    final token = await Session.getToken();

    final response = await Api.post(
      "carrito/agregar/",
      jsonEncode({"producto_id": productoId, "cantidad": 1}),
      token: token,
    );

    return response.statusCode == 200;
  }

  // ============================
  // Eliminar item del carrito
  // ============================
  static Future<bool> eliminar(int itemId) async {
    final token = await Session.getToken();

    final response =
        await Api.post("carrito/eliminar/$itemId/", "{}", token: token);

    return response.statusCode == 200;
  }
}
