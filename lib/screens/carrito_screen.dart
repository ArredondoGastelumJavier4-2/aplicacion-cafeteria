import 'package:flutter/material.dart';
import 'package:morning_sun_cafe/services/carrito_service.dart';
import 'package:morning_sun_cafe/models/carrito_item.dart';
import 'package:morning_sun_cafe/widgets/app_scaffold.dart';

class CarritoScreen extends StatefulWidget {
  const CarritoScreen({super.key});

  @override
  State<CarritoScreen> createState() => _CarritoScreenState();
}

class _CarritoScreenState extends State<CarritoScreen> {
  late Future<List<CarritoItem>> futureCarrito;

  @override
  void initState() {
    super.initState();
    futureCarrito = CarritoService.obtenerCarrito();
  }

  void refrescar() {
    setState(() {
      futureCarrito = CarritoService.obtenerCarrito();
    });
  }

  double calcularTotal(List<CarritoItem> items) {
    double total = 0;
    for (var i in items) {
      total += (i.precio * i.cantidad);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Mi carrito",
      body: FutureBuilder<List<CarritoItem>>(
        future: futureCarrito,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error cargando el carrito",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            );
          }

          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return const Center(
              child: Text(
                "Tu carrito está vacío 🛒",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            );
          }

          final total = calcularTotal(items);

          return Column(
            children: [
              // ================= LISTA =================
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            (item.imagen != null && item.imagen!.isNotEmpty)
                                ? item.imagen!
                                : "https://via.placeholder.com/100",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),

                        title: Text(
                          item.nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        subtitle: Text(
                          "Cantidad: ${item.cantidad}",
                          style: const TextStyle(color: Colors.black54),
                        ),

                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "\$${item.precio}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8B5E3C), // café
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final ok = await CarritoService.eliminar(item.id);

                                if (ok && mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Producto eliminado"),
                                    ),
                                  );
                                  refrescar();
                                }
                              },
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ================= TOTAL + BOTÓN =================
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8EBD8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total:",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5A3E2B),
                          ),
                        ),
                        Text(
                          "\$${total.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE68A00),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE68A00),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, "/pago");
                        },
                        child: const Text(
                          "Ir a pagar",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
