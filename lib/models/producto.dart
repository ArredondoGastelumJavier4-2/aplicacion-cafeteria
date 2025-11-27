class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String? imagen;
  final int categoriaId;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagen,
    required this.categoriaId,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json["id"] ?? 0,
      nombre: json["nombre"] ?? "",
      descripcion: json["descripcion"] ?? "",
      precio: double.tryParse(json["precio"].toString()) ?? 0.0,
      imagen: json["imagen"], // puede venir null
      categoriaId: json["categoria_id"] ?? 0,
    );
  }
}
