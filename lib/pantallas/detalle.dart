
import 'package:flutter/material.dart';
import '../modelos/reporte.dart';

class DetalleScreen extends StatelessWidget {
  final Reporte reporte;

  const DetalleScreen({
    super.key,
    required this.reporte,
  });

  Color obtenerColorEstado() {
    switch (reporte.estado) {
      case 'Pendiente':
        return Colors.orange;
      case 'En proceso':
        return Colors.blue;
      case 'Atendido':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del reporte'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.assignment,
              size: 60,
              color: Colors.green,
            ),

            const SizedBox(height: 25),

            const Text(
              'Categoría',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              reporte.categoria,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 25),

            const Text(
              'Descripción del problema',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              reporte.descripcion,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            const Text(
              'Estado del reporte',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Chip(
              label: Text(
                reporte.estado,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              backgroundColor: obtenerColorEstado(),
            ),
          ],
        ),
      ),
    );
  }
}
