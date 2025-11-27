class CarritoItem {
  final int id;
  final int productoId;
  final String nombre;
  final int cantidad;
  final double precio;
  final double subtotal;
  final String? imagen;
  final String? nota;

  CarritoItem({
    required this.id,
    required this.productoId,
    required this.nombre,
    required this.cantidad,
    required this.precio,
    required this.subtotal,
    this.imagen,
    this.nota,
  });

  factory CarritoItem.fromJson(Map<String, dynamic> json) {
    return CarritoItem(
      id: json["id"],
      productoId: json["producto_id"],
      nombre: json["nombre"],
      cantidad: json["cantidad"],
      precio: (json["precio_unitario"] as num).toDouble(),
      subtotal: (json["subtotal"] as num).toDouble(),
      imagen: json["imagen"],
      nota: json["nota"],
    );
  }
}
