import 'package:flutter/material.dart';
import 'notas_view.dart';
import 'imc_view.dart';
import 'galeria_view.dart';
import 'par_impar_view.dart';

class KitOfflineView extends StatelessWidget {
  const KitOfflineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kit Offline')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.note),
            title: const Text('Notas Rápidas'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotasView()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text('Calculadora IMC'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const IMCView()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.image),
            title: const Text('Galería Local'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const GaleriaView()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.games),
            title: const Text('Par o Impar'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ParImparView()),
            ),
          ),
        ],
      ),
    );
  }
}
