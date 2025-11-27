import 'package:flutter/material.dart';
import '../theme.dart';
import 'app_drawer.dart';

class AppScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final bool showActions;

  const AppScaffold({
    super.key,
    required this.title,
    required this.body,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            // Logo pequeño a la izquierda
            Image.asset(
              'assets/images/logo_.png',
              height: 32,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: showActions
            ? [
                IconButton(
                  icon: const Icon(Icons.receipt_long),
                  tooltip: "Mis pedidos",
                  onPressed: () => Navigator.pushNamed(context, "/pedidos"),
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  tooltip: "Mi carrito",
                  onPressed: () => Navigator.pushNamed(context, "/carrito"),
                ),
              ]
            : null,
      ),
      drawer: const AppDrawer(),
      body: body,
    );
  }
}
