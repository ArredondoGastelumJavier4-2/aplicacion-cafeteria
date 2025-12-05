import 'dart:convert';
import 'package:morning_sun_cafe/services/api.dart';
import 'package:morning_sun_cafe/utils/session.dart';
import 'package:morning_sun_cafe/models/pedido.dart';

class PedidosService {

  // ============================
  // Obtener lista de pedidos
  // ============================
  static Future<List<Pedido>> obtenerPedidos() async {
    final token = await Session.getToken();

    print("TOKEN EN PEDIDOS ===> $token");

    final response = await Api.get("pedidos/", token: token);

    print("STATUS PEDIDOS ===> ${response.statusCode}");
    print("BODY PEDIDOS ===> ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data is! List) return [];

      return data.map<Pedido>((p) => Pedido.fromListJson(p)).toList();
    } else {
      throw Exception("Error obteniendo pedidos");
    }
  }

  // ============================
  // Obtener detalle de un pedido
  // ============================
  static Future<Pedido> obtenerDetalle(int pedidoId) async {
    final token = await Session.getToken();

    final response = await Api.get("pedidos/$pedidoId/", token: token);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Pedido.fromDetailJson(data);
    } else {
      throw Exception("Error obteniendo detalle del pedido");
    }
  }

  // ============================
  // Confirmar pago / Crear pedido
  // ============================
  static Future<Map<String, dynamic>> confirmarPago({
    required String metodoPago,
    int? mesa,
  }) async {
    final token = await Session.getToken();

    final body = {
      "metodo_pago": metodoPago,
      "mesa": mesa,
    };

    final response = await Api.post(
      "pago/confirmar/",
      jsonEncode(body),
      token: token,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al confirmar el pago");
    }
  }
}
