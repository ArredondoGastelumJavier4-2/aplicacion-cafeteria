import 'package:flutter/material.dart';
import 'package:morning_sun_cafe/models/pedido.dart';
import 'package:morning_sun_cafe/services/pedidos_service.dart';
import '../theme.dart';

class PedidoDetalleScreen extends StatefulWidget {
  final int pedidoId;

  const PedidoDetalleScreen({super.key, required this.pedidoId});

  @override
  State<PedidoDetalleScreen> createState() => _PedidoDetalleScreenState();
}

class _PedidoDetalleScreenState extends State<PedidoDetalleScreen> {
  late Future<Pedido> futurePedido;

  @override
  void initState() {
    super.initState();
    futurePedido = PedidosService.obtenerDetalle(widget.pedidoId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Pedido #${widget.pedidoId}"),
        backgroundColor: AppColors.brown,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<Pedido>(
        future: futurePedido,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text(
                "Error al cargar detalle",
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          }

          final pedido = snapshot.data!;
          final items = pedido.items ?? [];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ==========================
              // INFORMACIÓN GENERAL
              // ==========================
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Información del pedido",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Fecha: ${pedido.fecha}\n"
                      "Estado: ${pedido.estatus}\n"
                      "Método de pago: ${pedido.metodoPago}\n"
                      "Total: \$${pedido.total.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ==========================
              // LISTA DE PRODUCTOS
              // ==========================
              const Text(
                "Productos",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brown,
                ),
              ),

              const SizedBox(height: 12),

              ...items.map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: item.imagen != null
                          ? Image.network(
                              item.imagen!,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 60,
                              height: 60,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.fastfood,
                                  color: AppColors.brown),
                            ),
                    ),
                    title: Text(
                      item.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.brown,
                      ),
                    ),
                    subtitle: Text(
                      "Cantidad: ${item.cantidad}\n"
                      "Precio unitario: \$${item.precioUnitario}\n"
                      "Subtotal: \$${item.subtotal}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: item.nota != null && item.nota!.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.note,
                                color: AppColors.accent),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  title: const Text(
                                    "Nota del cliente",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.brown,
                                    ),
                                  ),
                                  content: Text(item.nota!),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context),
                                      child: const Text(
                                        "Cerrar",
                                        style: TextStyle(
                                            color: AppColors.accent),
                                      ),
                                    )
                                  ],
                                ),
                              );
                            },
                          )
                        : null,
                  ),
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }
}
