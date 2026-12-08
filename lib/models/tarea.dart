class Tarea {
  final int? id;
  final String descripcion;
  final String fecha;

  Tarea({this.id, required this.descripcion, required this.fecha});

  Map<String, dynamic> toMap() {
    return {'id': id, 'descripcion': descripcion, 'fecha': fecha};
  }

  factory Tarea.fromMap(Map<String, dynamic> map) {
    return Tarea(
      id: map['id'] as int,
      descripcion: map['descripcion'] as String,
      fecha: map['fecha'] as String,
    );
  }
}
