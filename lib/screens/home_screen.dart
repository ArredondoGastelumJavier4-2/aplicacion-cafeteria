import 'package:flutter/material.dart';
import '../widgets/app_scaffold.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Inicio",
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =============================
            // LOGO + BIENVENIDA
            // =============================
            Center(
              child: Image.asset(
                "assets/images/logo_.png",
                height: 110,
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: Text(
                "Morning Sun Café",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brownDark,
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                "Empieza tu día con el sabor del amanecer ☕",
                style: TextStyle(fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            // =============================
            // TARJETAS DE ACCESO RÁPIDO
            // =============================
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 4 / 3,
                children: [
                  _HomeCard(
                    icon: Icons.restaurant_menu_rounded,
                    title: "Ver menú",
                    subtitle: "Explora categorías",
                    onTap: () => Navigator.pushNamed(context, "/categorias"),
                  ),
                  _HomeCard(
                    icon: Icons.shopping_cart_rounded,
                    title: "Mi carrito",
                    subtitle: "Revisa tu orden",
                    onTap: () => Navigator.pushNamed(context, "/carrito"),
                  ),
                  _HomeCard(
                    icon: Icons.receipt_long_rounded,
                    title: "Mis pedidos",
                    subtitle: "Revisa tu historial",
                    onTap: () => Navigator.pushNamed(context, "/pedidos"),
                  ),

                  // =============================
                  // BOTÓN NUEVO: VER TODOS
                  // =============================
                  _HomeCard(
                    icon: Icons.list_alt_rounded,
                    title: "Ver productos",
                    subtitle: "Todos los artículos",
                    onTap: () => Navigator.pushNamed(context, "/productos"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================================================
// TARJETA DE ACCESO RÁPIDO (component estilizado)
// ===================================================
class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.brown.withOpacity(0.25),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 36,
                color: AppColors.accent,
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brown,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
