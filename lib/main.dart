import 'package:flutter/material.dart';

void main() => runApp(const PerfilApp());

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfil - Jhonatan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),
      home: PerfilPage(),
    );
  }
}

class PerfilPage extends StatelessWidget {
  PerfilPage({super.key});

  // Datos personalizados (cámbialos si quieres)
  final String nombre = "Jhonatan Valenzuela";
  final String descripcion =
      "Desarrollador móvil | Apasionado por Flutter y diseño UI | Aprendiz SENA";
  final List<String> habilidades = [
    "Programación",
    "Diseño UI",
    "Git y GitHub",
    "Testing",
    "Deploy Web",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil - Jhonatan"),
        backgroundColor: Colors.amber, // color personalizado
        actions: [
          IconButton(
            tooltip: "Llamada",
            icon: const Icon(Icons.wifi_calling),
            onPressed: () => debugPrint("Llamada"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- Imagen de perfil + Nombre y descripción dentro de un Container ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                // imagen de perfil
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset(
                      'assets/perfil.jpg',
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                //nombre
                Text(
                  nombre,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  descripcion,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // --- ROW iconos redes sociales (orden y colores personalizados) ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                tooltip: "WhatsApp",
                onPressed: () => debugPrint("Abrir WhatsApp"),
                icon: const Icon(Icons.chat),
                iconSize: 34,
                color: Colors.green,
              ),
              IconButton(
                tooltip: "Email",
                onPressed: () => debugPrint("Enviar Email"),
                icon: const Icon(Icons.email),
                iconSize: 34,
                color: Colors.redAccent,
              ),
              IconButton(
                tooltip: "Facebook",
                onPressed: () => debugPrint("Abrir Facebook"),
                icon: const Icon(Icons.facebook),
                iconSize: 34,
                color: Colors.blue,
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Habilidades',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                for (int i = 0; i < habilidades.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                        onPressed: () => debugPrint(
                          "Presionaste: ${habilidades[i]} - ",
                        ),
                        child: Text(habilidades[i]),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 18),

          // --- GridView de proyectos (3 columnas) ---
          const Text(
            'Proyectos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 260, // altura fija para que se muestre dentro de ListView
            child: GridView.count(
              crossAxisCount: 3, // variación: 3 columnas
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              padding: const EdgeInsets.all(4),
              children: [
                _projectTile(context, 'assets/p1.png', 'Proyecto A'),
                _projectTile(context, 'assets/p2.png', 'Proyecto B'),
                _projectTile(context, 'assets/p3.png', 'Proyecto C'),
              ],
            ),
          ),

          // botón superpuesto en la esquina superior derecha
          Positioned(
            top: 8,
            right: 8,
            child: ElevatedButton(
              onPressed: () => debugPrint("Ver Proyecto Destacado"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.85),
                foregroundColor: Colors.black,
              ),
              child: const Text("Ver"),
            ),
          ), // --- Align para la versión (abajo a la derecha) ---
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "Versión 1.0",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }

  // Helper: tile para proyecto
  Widget _projectTile(BuildContext context, String assetPath, String title) {
    return GestureDetector(
      onTap: () => debugPrint("Abriste $title"),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
            color: Colors.grey.shade200,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  assetPath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, _, __) =>
                      Container(color: Colors.grey.shade300),
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    width: double.infinity,
                    color: Colors.black.withOpacity(0.35),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
