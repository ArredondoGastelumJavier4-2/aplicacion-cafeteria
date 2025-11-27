import 'package:flutter/material.dart';
import '../models/categoria.dart';
import '../services/categorias_service.dart';
import '../widgets/app_scaffold.dart';

// Mapa nombre de categoría -> asset local
// Asegúrate de tener estos archivos en assets/images/
final Map<String, String> categoriaAssets = {
  "entradas": "assets/images/entradas.png",
  "platillos del fogón": "assets/images/platillos.png",
  "platillos de fogón": "assets/images/platillos.png", // por si el nombre cambia
  "antojitos": "assets/images/antojitos.png",
  "bebidas": "assets/images/bebidas.png",
  "postres": "assets/images/postres.png",
};

class CategoriaScreen extends StatefulWidget {
  const CategoriaScreen({super.key});

  @override
  State<CategoriaScreen> createState() => _CategoriaScreenState();
}

class _CategoriaScreenState extends State<CategoriaScreen> {
  late Future<List<Categoria>> futureCategorias;

  @override
  void initState() {
    super.initState();
    futureCategorias = CategoriasService.obtenerCategorias();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "Categorías",
      body: FutureBuilder<List<Categoria>>(
        future: futureCategorias,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error al cargar categorías",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          final categorias = snapshot.data ?? [];

          if (categorias.isEmpty) {
            return const Center(
              child: Text(
                "No hay categorías disponibles",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==============================
              // LINK "VER TODOS LOS PRODUCTOS"
              // ==============================
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {
                      // categoriaId = 0 -> mostrar TODOS
                      Navigator.pushNamed(
                        context,
                        "/productos",
                        arguments: 0,
                      );
                    },
                    icon: const Icon(Icons.list_alt_rounded),
                    label: const Text(
                      "Ver todos los productos",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ),

              // ==============================
              // GRID DE CATEGORÍAS
              // ==============================
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: categorias.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.92,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                  ),
                  itemBuilder: (context, index) {
                    final cat = categorias[index];

                    // clave en minúsculas para el mapa
                    final key = cat.nombre.toLowerCase().trim();
                    final assetPath = categoriaAssets[key] ??
                        "assets/images/entradas.png"; // fallback

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          "/productos",
                          arguments: cat.id, // 👈 aquí mandamos el ID real
                        );
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        shadowColor: Colors.brown.withOpacity(0.3),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(14),
                                ),
                                child: Image.asset(
                                  assetPath,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                cat.nombre,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5A3E2B),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
