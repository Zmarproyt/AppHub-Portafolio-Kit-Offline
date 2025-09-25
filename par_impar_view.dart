import 'package:flutter/material.dart';

class ParImparView extends StatefulWidget {
  const ParImparView({super.key});

  @override
  State<ParImparView> createState() => _ParImparViewState();
}

class _ParImparViewState extends State<ParImparView> {
  String? _eleccion;
  int? _numero;
  int usuario = 0, cpu = 0;

  void _jugar() {
    if (_eleccion == null || _numero == null) return;

    final random = (DateTime.now().millisecond % 6);
    final suma = _numero! + random;
    final esPar = suma % 2 == 0;
    final gana =
        (_eleccion == 'Par' && esPar) || (_eleccion == 'Impar' && !esPar);

    if (gana) {
      usuario++;
    } else {
      cpu++;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'CPU: $random, Suma: $suma - ${gana ? 'Ganaste' : 'Perdiste'}',
        ),
      ),
    );
    setState(() {});
  }

  void _reiniciar() {
    setState(() {
      usuario = 0;
      cpu = 0;
      _eleccion = null;
      _numero = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Par o Impar')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Elección Par o Impar
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Par', label: Text('Par')),
                ButtonSegment(value: 'Impar', label: Text('Impar')),
              ],
              selected: _eleccion == null ? <String>{} : {_eleccion!},
              emptySelectionAllowed: true, // <- clave para evitar el crash
              onSelectionChanged: (Set<String> newSelection) {
                setState(() {
                  _eleccion = newSelection.isEmpty ? null : newSelection.first;
                });
              },
            ),
            const SizedBox(height: 20),

            // Elección de número
            const Text('Elige un número:'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (i) {
                final isSelected = _numero == i;
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? Colors.blue.shade700 : null,
                    foregroundColor: isSelected ? Colors.white : null,
                  ),
                  onPressed: () => setState(() => _numero = i),
                  child: Text('$i'),
                );
              }),
            ),
            const SizedBox(height: 20),

            // Marcador
            Text(
              'Marcador - Tú: $usuario | CPU: $cpu',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Botones de acción
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Jugar'),
                  onPressed: _jugar,
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reiniciar'),
                  onPressed: _reiniciar,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
