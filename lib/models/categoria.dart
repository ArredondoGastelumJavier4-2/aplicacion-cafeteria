class Categoria {
  final int id;
  final String nombre;
  final String? descripcion;
  final String? imagen; // si más adelante quieres agregar imágenes

  Categoria({
    required this.id,
    required this.nombre,
    this.descripcion,
    this.imagen,
  });

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      imagen: json['imagen'], // Django la manda si existe
    );
  }
}
