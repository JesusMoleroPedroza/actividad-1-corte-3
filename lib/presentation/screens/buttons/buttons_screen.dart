import 'package:flutter/material.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Botones'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const Text(
              'Redes sociales:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // FACEBOOK
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 105, 184, 249),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriste Facebook')),
                );
              },
              icon: const Icon(Icons.facebook),
              label: const Text('Facebook'),
            ),

            const SizedBox(height: 10),

            // YOUTUBE
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 114, 104),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriste YouTube')),
                );
              },
              icon: const Icon(Icons.play_circle_fill),
              label: const Text('YouTube'),
            ),

            const SizedBox(height: 10),

            // INSTAGRAM
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 161, 217, 88),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriste Instagram')),
                );
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text('Instagram'),
            ),

            const SizedBox(height: 10),

            // TELEGRAM
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 90, 202, 254),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriste Telegram')),
                );
              },
              icon: const Icon(Icons.send),
              label: const Text('Telegram'),
            ),

            const SizedBox(height: 10),

            // TIKTOK — usando icono genérico
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriste TikTok')),
                );
              },
              icon: const Icon(Icons.music_note),
              label: const Text('TikTok'),
            ),
          ],
        ),
      ),
    );
  }
}
