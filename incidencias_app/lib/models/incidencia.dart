class Incidencia {
  final String id;
  final String titulo;
  final String descripcion;
  final String categoria;
  final String prioridad;
  final String reportadoPor;
  final DateTime fecha;

  Incidencia({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.prioridad,
    required this.reportadoPor,
    required this.fecha,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'titulo': titulo,
    'descripcion': descripcion,
    'categoria': categoria,
    'prioridad': prioridad,
    'reportado_por': reportadoPor,
    'fecha': fecha.toIso8601String(),
    'timestamp': fecha.millisecondsSinceEpoch,
  };
}