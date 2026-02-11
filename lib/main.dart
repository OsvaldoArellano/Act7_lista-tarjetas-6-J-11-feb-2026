import 'package:flutter/material.dart';

void main() => runApp(AppPapeleria());

class AppPapeleria extends StatelessWidget {
  const AppPapeleria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Papeleria",
      home: Productos(),
    );
  }
} // fin clase AppPapeleria

class Productos extends StatelessWidget {
  const Productos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Papelería Arellano',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.camera_alt, color: Color.fromARGB(255, 255, 0, 0)),
          onPressed: () {
            // Acción para la cámara
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 253, 27, 216)),
            onPressed: () {
              // Acción para el corazón
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.amber),
            onPressed: () {
              // Acción para el lápiz
            },
          ),
        ],
      ),
      body: Container(
        color: Colors.grey[200], // Fondo ligero para que resalten las tarjetas
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: const [
            CustomCard(
              title: 'Jose Perez',
              subtitle: 'Vendedor',
              imageUrl:
                  'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/empleado1.png',
            ),
            CustomCard(
              title: 'Osiel Garcia',
              subtitle: 'Cajero',
              imageUrl:
                  'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/empleado2.jpg',
            ),
            CustomCard(
              title: 'Juan Avitia',
              subtitle: 'Intendente',
              imageUrl:
                  'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/empleado3.png',
            ),
          ],
        ),
      ),
    );
  }
} // fin clase Productos

class CustomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const CustomCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF001F3F), // Azul marino
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.white),
          onPressed: () {
            // Aquí puedes agregar la lógica del Like
          },
        ),
      ),
    );
  }
}
