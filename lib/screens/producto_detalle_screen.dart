import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/productos_service.dart';
import '../services/carrito_service.dart';
import '../widgets/app_scaffold.dart';
import '../theme.dart';

class ProductoDetalleScreen extends StatefulWidget {
  final int productoId;

  const ProductoDetalleScreen({super.key, required this.productoId});

  @override
  State<ProductoDetalleScreen> createState() => _ProductoDetalleScreenState();
}

class _ProductoDetalleScreenState extends State<ProductoDetalleScreen> {
  late Future<Producto> futureProducto;

  @override
  void initState() {
    super.initState();
    futureProducto = ProductosService.obtenerDetalle(widget.productoId);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Detalle del Producto",
      body: FutureBuilder<Producto>(
        future: futureProducto,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final p = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ----------------------------- IMAGEN -----------------------------
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    p.imagen ?? "https://via.placeholder.com/300",
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                // ----------------------------- NOMBRE -----------------------------
                Text(
                  p.nombre,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.brown,
                  ),
                ),

                const SizedBox(height: 8),

                // ----------------------------- PRECIO -----------------------------
                Text(
                  "\$${p.precio.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),

                const SizedBox(height: 20),

                // ----------------------------- DESCRIPCIÓN -----------------------------
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    p.descripcion?.isNotEmpty == true
                        ? p.descripcion!
                        : "Sin descripción",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: AppColors.brown,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ----------------------------- BOTÓN -----------------------------
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.add_shopping_cart),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final ok = await CarritoService.agregarProducto(p.id);

                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            ok
                                ? "Producto agregado al carrito"
                                : "Error al agregar producto",
                          ),
                        ),
                      );

                      if (ok) {
                        Navigator.pop(context); // 👈 regresar a la lista
                      }
                    },

                    label: const Text(
                      "Agregar al carrito",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
