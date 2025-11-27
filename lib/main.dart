import 'package:flutter/material.dart';

// PANTALLAS
import 'package:morning_sun_cafe/screens/login_screen.dart';
import 'package:morning_sun_cafe/screens/home_screen.dart';
import 'package:morning_sun_cafe/screens/categoria_screen.dart';
import 'package:morning_sun_cafe/screens/productos_screen.dart';
import 'package:morning_sun_cafe/screens/producto_detalle_screen.dart';
import 'package:morning_sun_cafe/screens/carrito_screen.dart';
import 'package:morning_sun_cafe/screens/pedidos_screen.dart';
import 'package:morning_sun_cafe/screens/pedido_detalle_screen.dart';
import 'package:morning_sun_cafe/screens/pago_screen.dart';

// TEMA VISUAL
import 'package:morning_sun_cafe/theme.dart';

void main() {
  runApp(const MorningSunCafe());
}

class MorningSunCafe extends StatelessWidget {
  const MorningSunCafe({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.light();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Morning Sun Café',

      // Tema global (colores, appbar, botones, fondo, etc.)
      theme: base.copyWith(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: base.colorScheme.copyWith(
          primary: AppColors.primary,
          secondary: AppColors.accent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        cardColor: AppColors.card,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
          ),
        ),
        chipTheme: base.chipTheme.copyWith(
          backgroundColor: AppColors.accent.withOpacity(0.15),
          labelStyle: const TextStyle(color: AppColors.brown),
        ),
      ),

      // Pantalla inicial → Login
      initialRoute: '/login',

      routes: {
        // ==========================
        // AUTH
        // ==========================
        '/login': (_) => const LoginScreen(),

        // ==========================
        // HOME
        // ==========================
        '/home': (_) => const HomeScreen(),

        // ==========================
        // CATEGORÍAS
        // ==========================
        '/categorias': (_) => const CategoriaScreen(),

        // ==========================
        // PRODUCTOS POR CATEGORÍA
        // ==========================
        '/productos': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;

          // Si no se mandó argumento → mostrar todos
          final categoriaId = args is int ? args : 0;

          return ProductosScreen(categoriaId: categoriaId);
        },
        // ==========================
        // DETALLE DE PRODUCTO
        // ==========================
        '/producto_detalle': (context) {
          final productoId = ModalRoute.of(context)!.settings.arguments as int;

          return ProductoDetalleScreen(productoId: productoId);
        },

        // ==========================
        // CARRITO
        // ==========================
        '/carrito': (_) => const CarritoScreen(),

        // ==========================
        // PEDIDOS LISTA
        // ==========================
        '/pedidos': (_) => const PedidosScreen(),

        // ==========================
        // PAGO
        // ==========================
        '/pago': (_) => const PagoScreen(),
      },

      // ==========================
      // RUTA DESCONOCIDA
      // ==========================
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                '404 | Ruta no encontrada',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        );
      },
    );
  }
}
