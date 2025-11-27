class PedidoItem {
  final int productoId;
  final String nombre;
  final int cantidad;
  final double precioUnitario;
  final double subtotal;
  final String? nota;
  final String? imagen;

  PedidoItem({
    required this.productoId,
    required this.nombre,
    required this.cantidad,
    required this.precioUnitario,
    required this.subtotal,
    this.nota,
    this.imagen,
  });

  factory PedidoItem.fromJson(Map<String, dynamic> json) {
    return PedidoItem(
      productoId: json["producto_id"],
      nombre: json["nombre"],
      cantidad: json["cantidad"],
      precioUnitario: json["precio_unitario"].toDouble(),
      subtotal: json["subtotal"].toDouble(),
      nota: json["nota"],
      imagen: json["imagen"],
    );
  }
}
