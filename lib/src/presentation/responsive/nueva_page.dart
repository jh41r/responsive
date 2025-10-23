import 'package:flutter/material.dart';

class NuevaPage extends StatelessWidget{
  const NuevaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contenido con AspectRatio')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0), // Aumentamos el padding
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Estirar el contenido
            children: [
              // 🖼️ 1. IMAGEN RESPONSIVA USANDO ASPECTRATIO
              // El AspectRatio mantiene la proporción de la imagen (ej: 16:9)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    // Puedes reemplazar esto con un Image.network, Image.asset, etc.
                    child: Icon(
                      Icons.image,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 📝 2. TEXTO INFORMATIVO
              const Text(
                'Esta es una demostración de una interfaz con elementos clave. '
                'Utilizamos AspectRatio para asegurar que el área de la imagen mantenga '
                'una proporción visualmente agradable (16:9), independientemente del '
                'giro del dispositivo.',
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(179, 0, 0, 0),
                ),
              ),

              const SizedBox(height: 40),

              Image.asset(
              'assets/img/fondito.jpg',
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.cover,
              color: Colors.black54,
              colorBlendMode: BlendMode.darken,
              ),

              const SizedBox(height: 40),

              // 🔙 3. BOTÓN DE VOLVER
              ElevatedButton.icon(
                onPressed: () {
                  // Vuelve a la pantalla anterior en la pila de navegación.
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                label: const Text(
                  'Volver a la Principal',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreenAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}