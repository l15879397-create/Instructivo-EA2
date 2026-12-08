import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/tarea.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> obtenerBaseDatos() async {
    if (_database != null) {
      return _database!;
    }

    final String carpeta = await getDatabasesPath();
    final String ruta = join(carpeta, 'agenda_tareas.db');

    debugPrint('Base de datos: $ruta');

    _database = await openDatabase(
      ruta,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE tareas (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            descripcion TEXT NOT NULL,
            fecha TEXT NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  static Future<int> insertarTarea(Tarea tarea) async {
    final Database db = await obtenerBaseDatos();

    return db.insert('tareas', tarea.toMap());
  }

  static Future<List<Tarea>> obtenerTareas() async {
    final Database db = await obtenerBaseDatos();
    final List<Map<String, dynamic>> registros = await db.query(
      'tareas',
      orderBy: 'fecha ASC',
    );
    return registros

    .map((registro) => Tarea.fromMap(registro))
    .toList();
  }
}
