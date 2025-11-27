import 'package:flutter/material.dart';
import '../widgets/app_scaffold.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      body: Center(child: Text('Bienvenido al Home')),
      title: 'Morning Sun Café',
    );
  }
}
