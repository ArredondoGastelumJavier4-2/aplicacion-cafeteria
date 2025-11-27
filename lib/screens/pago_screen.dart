import 'package:flutter/material.dart';
import 'package:morning_sun_cafe/services/carrito_service.dart';
import 'package:morning_sun_cafe/services/pedidos_service.dart';
import '../theme.dart'; // ⬅️ importante para colores

class PagoScreen extends StatefulWidget {
  const PagoScreen({super.key});

  @override
  State<PagoScreen> createState() => _PagoScreenState();
}

class _PagoScreenState extends State<PagoScreen> {
  int? mesaSeleccionada;
  String metodoPago = "tarjeta";
  double total = 0.0;
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarTotal();
  }

  Future<void> cargarTotal() async {
    final carrito = await CarritoService.obtenerCarrito();

    double t = 0;
    for (var item in carrito) {
      t += item.precio * item.cantidad;
    }

    setState(() {
      total = t;
      cargando = false;
    });
  }

  Future<void> confirmarPedido() async {
    setState(() => cargando = true);

    try {
      final respuesta = await PedidosService.confirmarPago(
        metodoPago: metodoPago,
        mesa: mesaSeleccionada,
      );

      setState(() => cargando = false);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            "Pedido confirmado",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.brown,
            ),
          ),
          content: Text(
            "Pedido #${respuesta['pedido_id']}\n"
            "Total: \$${respuesta['total']}\n"
            "Tiempo estimado: ${respuesta['tiempo_estimado']} minutos",
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text(
                "Aceptar",
                style: TextStyle(color: AppColors.accent),
              ),
            ),
          ],
        ),
      );
    } catch (e) {
      setState(() => cargando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error al confirmar el pedido")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Confirmar Pago"),
        backgroundColor: AppColors.brown,
        foregroundColor: Colors.white,
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ====================
                  // TOTAL
                  // ====================
                  const Text(
                    "Total a pagar:",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brown,
                    ),
                  ),
                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ====================
                  // MÉTODO DE PAGO
                  // ====================
                  const Text(
                    "Método de pago",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brown,
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        RadioListTile(
                          activeColor: AppColors.accent,
                          title: const Text("Tarjeta"),
                          value: "tarjeta",
                          groupValue: metodoPago,
                          onChanged: (v) => setState(() => metodoPago = v!),
                        ),
                        RadioListTile(
                          activeColor: AppColors.accent,
                          title: const Text("Pagar en sucursal"),
                          value: "sucursal",
                          groupValue: metodoPago,
                          onChanged: (v) => setState(() => metodoPago = v!),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ====================
                  // MESA
                  // ====================
                  const Text(
                    "Mesa (opcional)",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brown,
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: DropdownButton<int>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      hint: const Text("Seleccionar mesa"),
                      value: mesaSeleccionada,
                      items: List.generate(
                        10,
                        (i) => DropdownMenuItem(
                          value: i + 1,
                          child: Text("Mesa ${i + 1}"),
                        ),
                      ),
                      onChanged: (v) => setState(() => mesaSeleccionada = v),
                    ),
                  ),

                  const Spacer(),

                  // ====================
                  // BOTÓN CONFIRMAR
                  // ====================
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: confirmarPedido,
                      child: const Text(
                        "Confirmar pedido",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
