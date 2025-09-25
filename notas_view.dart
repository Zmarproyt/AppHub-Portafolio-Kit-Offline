import 'package:flutter/material.dart';

class NotasView extends StatefulWidget {
  const NotasView({super.key});

  @override
  State<NotasView> createState() => _NotasViewState();
}

class _NotasViewState extends State<NotasView> {
  final List<String> _notas = [];
  final _controller = TextEditingController();

  void _agregarNota() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;
    setState(() => _notas.add(texto));
    _controller.clear();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Nota agregada')));
  }

  void _borrarTodo() {
    setState(() => _notas.clear());
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Todas las notas borradas')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Rápidas'),
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: _borrarTodo),
        ],
      ),
      body: ListView.builder(
        itemCount: _notas.length,
        itemBuilder: (_, i) => ListTile(title: Text(_notas[i])),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Nueva Nota'),
            content: TextField(
              controller: _controller,
              decoration: const InputDecoration(hintText: 'Escribe aquí'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _agregarNota();
                },
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
