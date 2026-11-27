
import 'package:flutter/material.dart';
import '../modelos/reporte.dart';

class NuevoReporteScreen extends StatefulWidget {
  const NuevoReporteScreen({super.key});

  @override
  State<NuevoReporteScreen> createState() =>
      _NuevoReporteScreenState();
}

class _NuevoReporteScreenState
    extends State<NuevoReporteScreen> {

  String categoriaSeleccionada = 'Baches';

  final TextEditingController descripcionController =
      TextEditingController();

  final List<String> categorias = [
    'Baches',
    'Alumbrado público',
    'Basura',
  ];

  @override
  void dispose() {
    descripcionController.dispose();
    super.dispose();
  }

  void guardarReporte() {
    final descripcion = descripcionController.text.trim();

    if (descripcion.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe una descripción del problema'),
        ),
      );
      return;
    }

    final nuevoReporte = Reporte(
      categoria: categoriaSeleccionada,
      descripcion: descripcion,
      estado: 'Pendiente',
    );

    Navigator.pop(context, nuevoReporte);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo reporte'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            const Icon(
              Icons.add_location_alt,
              size: 65,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            const Text(
              'Reportar un problema',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Categoría del problema',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              initialValue: categoriaSeleccionada,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: categorias.map((categoria) {
                return DropdownMenuItem(
                  value: categoria,
                  child: Text(categoria),
                );
              }).toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() {
                    categoriaSeleccionada = valor;
                  });
                }
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Descripción del problema',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: descripcionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Describe dónde y qué problema existe...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: guardarReporte,
              icon: const Icon(Icons.save),
              label: const Text('Guardar reporte'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
