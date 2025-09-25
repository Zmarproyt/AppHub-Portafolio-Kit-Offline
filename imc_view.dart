import 'package:flutter/material.dart';

class IMCView extends StatefulWidget {
  const IMCView({super.key});

  @override
  State<IMCView> createState() => _IMCViewState();
}

class _IMCViewState extends State<IMCView> {
  final _formKey = GlobalKey<FormState>();
  final _estaturaCtrl = TextEditingController();
  final _pesoCtrl = TextEditingController();

  String _resultado = '';

  void _calcular() {
    if (!_formKey.currentState!.validate()) return;

    final estatura = double.parse(_estaturaCtrl.text.replaceAll(',', '.'));
    final peso = double.parse(_pesoCtrl.text.replaceAll(',', '.'));

    final imc = peso / (estatura * estatura);

    String categoria;
    if (imc < 18.5) {
      categoria = 'Bajo peso';
    } else if (imc < 25) {
      categoria = 'Normal';
    } else if (imc < 30) {
      categoria = 'Sobrepeso';
    } else {
      categoria = 'Obesidad';
    }

    setState(() {
      _resultado = 'IMC: ${imc.toStringAsFixed(2)}  ($categoria)';
    });
  }

  void _limpiar() {
    _formKey.currentState!.reset();
    _estaturaCtrl.clear();
    _pesoCtrl.clear();
    setState(() => _resultado = '');
  }

  @override
  void dispose() {
    _estaturaCtrl.dispose();
    _pesoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora IMC')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _estaturaCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Estatura (m)',
                  hintText: 'Ej: 1.75',
                ),
                validator: (value) {
                  final v = double.tryParse(value!.replaceAll(',', '.'));
                  if (v == null || v <= 0 || v > 3) {
                    return 'Ingresa una estatura válida (ej: 1.75)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pesoCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Peso (kg)',
                  hintText: 'Ej: 68.5',
                ),
                validator: (value) {
                  final v = double.tryParse(value!.replaceAll(',', '.'));
                  if (v == null || v <= 0 || v > 500) {
                    return 'Ingresa un peso válido (ej: 68.5)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calcular'),
                    onPressed: _calcular,
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.clear),
                    label: const Text('Limpiar'),
                    onPressed: _limpiar,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_resultado.isNotEmpty)
                Text(
                  _resultado,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
