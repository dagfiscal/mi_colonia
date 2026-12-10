import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AjustesScreen extends StatefulWidget {
  const AjustesScreen({super.key});

  @override
  State<AjustesScreen> createState() => _AjustesScreenState();
}

class _AjustesScreenState extends State<AjustesScreen> {
  static const _nombreVecinoKey = 'nombre_vecino';

  final TextEditingController _nombreController = TextEditingController();
  bool _cargando = true;
  bool _guardando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarNombre();
  }

  Future<void> _cargarNombre() async {
    try {
      final preferencias = await SharedPreferences.getInstance();
      final nombre = preferencias.getString(_nombreVecinoKey) ?? '';

      if (!mounted) return;
      setState(() {
        _nombreController.text = nombre;
        _cargando = false;
      });
    } on Exception {
      if (!mounted) return;
      setState(() {
        _cargando = false;
        _error = 'No se pudo cargar el nombre guardado.';
      });
    }
  }

  Future<void> _guardarNombre() async {
    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      final preferencias = await SharedPreferences.getInstance();
      await preferencias.setString(_nombreVecinoKey, _nombreController.text);
    } on Exception {
      if (!mounted) return;
      setState(() {
        _guardando = false;
        _error = 'No se pudo guardar el nombre.';
      });
      return;
    }

    if (!mounted) return;
    setState(() {
      _guardando = false;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Nombre guardado')));
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nombreController,
              enabled: !_cargando && !_guardando,
              decoration: const InputDecoration(
                labelText: 'Tu nombre de vecino',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _cargando || _guardando ? null : _guardarNombre,
              child: _guardando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar'),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_cargando) ...[
              const SizedBox(height: 16),
              const Center(child: CircularProgressIndicator()),
            ],
          ],
        ),
      ),
    );
  }
}
