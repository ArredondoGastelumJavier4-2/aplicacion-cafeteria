import 'package:flutter/material.dart';
import 'package:morning_sun_cafe/services/pedidos_service.dart';
import 'package:morning_sun_cafe/models/pedido.dart';
import 'package:morning_sun_cafe/screens/pedido_detalle_screen.dart';
import '../theme.dart';

class PedidosScreen extends StatefulWidget {
  const PedidosScreen({super.key});

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  late Future<List<Pedido>> futurePedidos;

  @override
  void initState() {
    super.initState();
    futurePedidos = PedidosService.obtenerPedidos();
  }

  void refrescar() {
    setState(() {
      futurePedidos = PedidosService.obtenerPedidos();
    });
  }

  Color _estatusColor(String estatus) {
    switch (estatus) {
      case "activo":
        return AppColors.accent; // dorado café
      case "listo":
        return Colors.green.shade600;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.brown,
        foregroundColor: Colors.white,
        title: const Text("Mis pedidos"),
        elevation: 2,
      ),
      body: FutureBuilder<List<Pedido>>(
        future: futurePedidos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error al cargar pedidos",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            );
          }

          final pedidos = snapshot.data ?? [];

          if (pedidos.isEmpty) {
            return const Center(
              child: Text(
                "Aún no tienes pedidos 📦",
                style: TextStyle(fontSize: 18, color: AppColors.brown),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: pedidos.length,
            itemBuilder: (context, index) {
              final p = pedidos[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),

                  // ---------- TÍTULO ----------
                  title: Text(
                    "Pedido #${p.id}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: AppColors.brown,
                    ),
                  ),

                  // ---------- SUBTÍTULO ----------
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      "Fecha: ${p.fecha}\nTotal: \$${p.total.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),

                  // ---------- BADGE DE ESTATUS ----------
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _estatusColor(p.estatus),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      p.estatus.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  // ---------- NAVEGAR ----------
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PedidoDetalleScreen(pedidoId: p.id),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
