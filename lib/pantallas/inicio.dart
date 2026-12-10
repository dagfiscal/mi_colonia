import 'package:flutter/material.dart';

import '../modelos/reporte.dart';
import 'detalle.dart';
import 'nuevo_reporte.dart';
import 'ajustes.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final List<Reporte> reportes = [
    const Reporte(
      categoria: 'Baches',
      descripcion: 'Bache grande en la calle principal.',
      estado: 'Pendiente',
    ),
    const Reporte(
      categoria: 'Alumbrado público',
      descripcion: 'Luminaria apagada en el parque.',
      estado: 'En proceso',
    ),
    const Reporte(
      categoria: 'Basura',
      descripcion: 'Acumulación de basura en la esquina.',
      estado: 'Atendido',
    ),
  ];

  Color obtenerColorEstado(String estado) {
    switch (estado) {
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

  IconData obtenerIcono(String categoria) {
    switch (categoria) {
      case 'Baches':
        return Icons.construction;
      case 'Alumbrado público':
        return Icons.lightbulb;
      case 'Basura':
        return Icons.delete;
      default:
        return Icons.location_on;
    }
  }

  Future<void> abrirNuevoReporte() async {
    final nuevoReporte = await Navigator.push<Reporte>(
      context,
      MaterialPageRoute(builder: (context) => const NuevoReporteScreen()),
    );

    if (!mounted) return;

    if (nuevoReporte != null) {
      setState(() {
        reportes.add(nuevoReporte);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Colonia'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Ajustes',
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AjustesScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: reportes.length,
        itemBuilder: (context, index) {
          final reporte = reportes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                obtenerIcono(reporte.categoria),
                color: Colors.green,
                size: 32,
              ),
              title: Text(
                reporte.categoria,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(reporte.descripcion),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(reporte.estado),
                    backgroundColor: obtenerColorEstado(reporte.estado)
                        .withValues(alpha: 0.15),
                    labelStyle: TextStyle(
                      color: obtenerColorEstado(reporte.estado),
                    ),
                  ),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleScreen(reporte: reporte),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: abrirNuevoReporte,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
