class Pedido {
  final int id;
  final String fecha;
  final double total;
  final String estatus;
  final String metodoPago;
  final List<PedidoItem>? items; // 👈 AHORA SÍ EXISTE

  Pedido({
    required this.id,
    required this.fecha,
    required this.total,
    required this.estatus,
    required this.metodoPago,
    this.items,
  });

  // ============================
  // PARA LISTA DE PEDIDOS
  // ============================
  factory Pedido.fromListJson(Map<String, dynamic> json) {
    return Pedido(
      id: json["id"] ?? 0,
      fecha: json["fecha"] ?? "",
      total: double.tryParse(json["total"].toString()) ?? 0.0,
      estatus: json["estatus"] ?? "desconocido",
      metodoPago: json["metodo_pago"] ?? "no definido",
    );
  }

  // ============================
  // PARA DETALLE DE PEDIDO
  // ============================
  factory Pedido.fromDetailJson(Map<String, dynamic> json) {
    return Pedido(
      id: json["id"] ?? 0,
      fecha: json["fecha"] ?? "",
      total: double.tryParse(json["total"].toString()) ?? 0.0,
      estatus: json["estatus"] ?? "desconocido",
      metodoPago: json["metodo_pago"] ?? "no definido",
      items: (json["items"] as List?)
          ?.map((i) => PedidoItem.fromJson(i))
          .toList(),
    );
  }
}

// ============================
// MODELO DE ITEMS DEL PEDIDO
// ============================
class PedidoItem {
  final String nombre;
  final int cantidad;
  final double precioUnitario;
  final double subtotal;
  final String? imagen;
  final String? nota;

  PedidoItem({
    required this.nombre,
    required this.cantidad,
    required this.precioUnitario,
    required this.subtotal,
    this.imagen,
    this.nota,
  });

  factory PedidoItem.fromJson(Map<String, dynamic> json) {
    return PedidoItem(
      nombre: json["nombre"] ?? "",
      cantidad: json["cantidad"] ?? 0,
      precioUnitario:
          double.tryParse(json["precio_unitario"].toString()) ?? 0.0,
      subtotal: double.tryParse(json["subtotal"].toString()) ?? 0.0,
      imagen: json["imagen"],
      nota: json["nota"],
    );
  }
}
