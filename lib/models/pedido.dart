import 'pedido_item.dart';

class Pedido {
  final int id;
  final String fecha;
  final double total;
  final String estatus;
  final String metodoPago;

  // Solo viene en detalle, no en lista
  final List<PedidoItem>? items;

  Pedido({
    required this.id,
    required this.fecha,
    required this.total,
    required this.estatus,
    required this.metodoPago,
    this.items,
  });

  // Para lista de pedidos
  factory Pedido.fromListJson(Map<String, dynamic> json) {
    return Pedido(
      id: json["id"],
      fecha: json["fecha"],
      total: json["total"].toDouble(),
      estatus: json["estatus"],
      metodoPago: json["metodo_pago"],
    );
  }

  // Para detalle de pedido
  factory Pedido.fromDetailJson(Map<String, dynamic> json) {
    final itemsJson = json["items"] as List;

    return Pedido(
      id: json["id"],
      fecha: json["fecha"],
      total: json["total"].toDouble(),
      estatus: json["estatus"],
      metodoPago: json["metodo_pago"],
      items: itemsJson.map((i) => PedidoItem.fromJson(i)).toList(),
    );
  }
}
