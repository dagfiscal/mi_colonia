
import 'package:flutter/material.dart';

void main() {
  runApp(const MiColoniaApp());
}

class MiColoniaApp extends StatelessWidget {
  const MiColoniaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Colonia',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const InicioScreen(),
    );
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Colonia'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'Reportes de mi comunidad',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          ReporteCard(
            categoria: 'Baches',
            descripcion: 'Bache grande en la calle principal.',
            estado: 'Pendiente',
            color: Colors.orange,
            icono: Icons.warning,
          ),
          ReporteCard(
            categoria: 'Alumbrado público',
            descripcion: 'Luminaria apagada en el parque.',
            estado: 'En proceso',
            color: Colors.blue,
            icono: Icons.lightbulb,
          ),
          ReporteCard(
            categoria: 'Basura',
            descripcion: 'Acumulación de basura en la esquina.',
            estado: 'Atendido',
            color: Colors.green,
            icono: Icons.delete,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Próximamente: registrar un reporte',
              ),
            ),
          );
        },
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class ReporteCard extends StatelessWidget {
  final String categoria;
  final String descripcion;
  final String estado;
  final Color color;
  final IconData icono;

  const ReporteCard({
    super.key,
    required this.categoria,
    required this.descripcion,
    required this.estado,
    required this.color,
    required this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(
          icono,
          color: Colors.green,
          size: 32,
        ),
        title: Text(
          categoria,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(descripcion),
              const SizedBox(height: 10),
              Chip(
                label: Text(
                  estado,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                backgroundColor: color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
