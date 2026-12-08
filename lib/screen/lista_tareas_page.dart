
import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/tarea.dart';

class ListaTareasPage extends StatefulWidget {
  const ListaTareasPage({super.key});

  @override
  State<ListaTareasPage> createState() => _ListaTareaPageState();
}

class _ListaTareaPageState extends State<ListaTareasPage> {
  late Future<List<Tarea>> _tareas;

  @override
  void initState() {
    super.initState();
    _tareas = DatabaseHelper.obtenerTareas();
  }

  // Recargar las tareas desde SQLite
  Future<void> _recargar() async {
    setState(() {
      _tareas = DatabaseHelper.obtenerTareas();
    });

    await _tareas;
  }

  // Determinar el estado de la tarea según su fecha
  String _estado(String fecha) {
    final DateTime ahora = DateTime.now();

    final String mes = ahora.month.toString().padLeft(2, '0');
    final String dia = ahora.day.toString().padLeft(2, '0');

    final String hoy = '${ahora.year}-$mes-$dia';

    if (fecha.compareTo(hoy) < 0) {
      return 'Vencida';
    } else if (fecha == hoy) {
      return 'Hoy';
    }

    return 'Pendiente';
  }

  // Asignar un color según el estado
  Color _colorEstado(String estado) {
    if (estado == 'Vencida') {
      return Colors.red;
    } else if (estado == 'Hoy') {
      return Colors.orange;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tareas registradas'),
      ),

      body: FutureBuilder<List<Tarea>>(
        future: _tareas,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final List<Tarea> tareas = snapshot.data ?? [];

          if (tareas.isEmpty) {
            return const Center(
              child: Text('No hay tareas registradas'),
            );
          }

          return RefreshIndicator(
            onRefresh: _recargar,

            child: ListView.builder(
              itemCount: tareas.length,

              itemBuilder: (context, index) {
                final Tarea tarea = tareas[index];

                final String estado = _estado(tarea.fecha);

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${tarea.id}'),
                    ),

                    title: Text(tarea.descripcion),

                    subtitle: Text('Fecha: ${tarea.fecha}'),

                    trailing: Text(
                      estado,
                      style: TextStyle(
                        color: _colorEstado(estado),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
