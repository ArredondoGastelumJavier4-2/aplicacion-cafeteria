import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/productos_service.dart';
import '../widgets/app_scaffold.dart';

class ProductosScreen extends StatefulWidget {
  final int categoriaId; // 0 = todos

  const ProductosScreen({super.key, required this.categoriaId});

  @override
  State<ProductosScreen> createState() => _ProductosScreenState();
}

class _ProductosScreenState extends State<ProductosScreen> {
  late Future<List<Producto>> futureProductos;

  @override
  void initState() {
    super.initState();

    // ----------------------------
    // LÓGICA CORREGIDA
    // ----------------------------
    if (widget.categoriaId == 0) {
      // Obtener TODOS
      futureProductos = ProductosService.obtenerTodos();
    } else {
      // Obtener filtrados
      futureProductos =
          ProductosService.obtenerPorCategoria(widget.categoriaId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Productos",
      body: FutureBuilder<List<Producto>>(
        future: futureProductos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error al cargar productos",
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          }

          final productos = snapshot.data ?? [];

          if (productos.isEmpty) {
            return const Center(
              child: Text(
                "No hay productos disponibles",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: productos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) {
              final p = productos[index];

              return GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  "/producto_detalle",
                  arguments: p.id,
                ),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            p.imagen ?? "https://via.placeholder.com/200",
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Text(
                              p.nombre,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "\$${p.precio.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
