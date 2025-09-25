import 'package:flutter/material.dart';

class GaleriaView extends StatelessWidget {
  const GaleriaView({super.key});

  final List<String> images = const [
    'assets/images/AudiF1Team.jpg',
    'assets/images/Ferrari.jpeg',
    'assets/images/McLaren.jpg',
    'assets/images/RedBull.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería F1')),
      body: GridView.count(
        crossAxisCount: 2,
        children: List.generate(images.length, (i) {
          return GestureDetector(
            onTap: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text('F1 Team ${i + 1}'),
                content: Image.asset(images[i], fit: BoxFit.cover),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cerrar'),
                  ),
                ],
              ),
            ),
            child: Card(child: Image.asset(images[i], fit: BoxFit.cover)),
          );
        }),
      ),
    );
  }
}
