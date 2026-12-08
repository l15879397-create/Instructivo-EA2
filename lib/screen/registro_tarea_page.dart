
import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/tarea.dart';
import 'lista_tareas_page.dart';

class RegistroTareaPage extends StatefulWidget {
  const RegistroTareaPage({super.key});

  @override
  State<RegistroTareaPage> createState() => _RegistroTareaPageState();
}

class _RegistroTareaPageState extends State<RegistroTareaPage> {
  final _formKey = GlobalKey<FormState>();

  final _tareaController = TextEditingController();
  final _fechaController = TextEditingController();

  @override
  void dispose() {
    _tareaController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  // Seleccionar fecha mediante calendario
  Future<void> _seleccionarFecha() async {
    final DateTime hoy = DateUtils.dateOnly(DateTime.now());

    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: hoy,
      firstDate: hoy,
      lastDate: DateTime(hoy.year + 5),
    );

    if (fecha != null) {
      final String mes = fecha.month.toString().padLeft(2, '0');
      final String dia = fecha.day.toString().padLeft(2, '0');

      setState(() {
        _fechaController.text = '${fecha.year}-$mes-$dia';
      });
    }
  }

  // Guardar tarea en SQLite
  Future<void> _guardarTarea() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final Tarea tarea = Tarea(
      descripcion: _tareaController.text.trim(),
      fecha: _fechaController.text,
    );

    try {
      final int id = await DatabaseHelper.insertarTarea(tarea);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Tarea registrada con el número $id'),
          backgroundColor: Colors.green,
        ),
      );

      _tareaController.clear();
      _fechaController.clear();

    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al registrar la tarea: $error'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Navegar a la lista de tareas
  void _verTareas() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ListaTareasPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.event_note),
        title: const Text('Programar tareas'),

        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'Ver tareas',
            onPressed: _verTareas,
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              // Campo de descripción
              TextFormField(
                controller: _tareaController,
                maxLength: 100,

                decoration: const InputDecoration(
                  labelText: 'Tarea',
                  hintText: 'Ejemplo: Estudiar para el examen',
                  prefixIcon: Icon(Icons.task_alt),
                  border: OutlineInputBorder(),
                ),

                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Escriba la tarea';
                  }

                  if (valor.trim().length < 5) {
                    return 'Debe tener mínimo 5 caracteres';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Campo de fecha
              TextFormField(
                controller: _fechaController,
                readOnly: true,
                onTap: _seleccionarFecha,

                decoration: const InputDecoration(
                  labelText: 'Fecha programada',
                  hintText: 'Toque para seleccionar la fecha',
                  prefixIcon: Icon(Icons.calendar_month),
                  border: OutlineInputBorder(),
                ),

                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Seleccione una fecha';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // Botón de registro
              ElevatedButton.icon(
                onPressed: _guardarTarea,
                icon: const Icon(Icons.save),
                label: const Text('Registrar tarea'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
