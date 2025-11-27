import 'package:flutter/material.dart';
import '../utils/session.dart';
import '../theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            margin: EdgeInsets.zero,
            padding: EdgeInsets.zero,
            child: Container
            (
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/logo_.png',
                      height: 60,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Morning Sun Café",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Inicio"),
            onTap: () => Navigator.pushReplacementNamed(context, "/home"),
          ),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text("Categorías"),
            onTap: () => Navigator.pushReplacementNamed(context, "/categorias"),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Mi carrito"),
            onTap: () => Navigator.pushNamed(context, "/carrito"),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text("Mis pedidos"),
            onTap: () => Navigator.pushNamed(context, "/pedidos"),
          ),

          const Spacer(),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Cerrar sesión"),
            onTap: () async {
              await Session.clear();
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
