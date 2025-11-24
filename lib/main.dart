import 'package:flutter/material.dart';
import 'package:morning_sun_cafe/screens/home.dart';

void main() {
  runApp(const MorningSunCafe());
}

class MorningSunCafe extends StatelessWidget {
  const MorningSunCafe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Morning Sun Café',
      initialRoute: '/home',
      routes: {'/home': (context) => const HomePage()},
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                '404 Ruta no encontrada',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        );
      },
    );
  }
}
