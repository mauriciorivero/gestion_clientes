class Usuario {
  final int? id;
  final String primerNombre;
  final String primerApellido;
  final DateTime? fechaNacimiento;

  Usuario({
    this.id,
    required this.primerNombre,
    required this.primerApellido,
    this.fechaNacimiento,
  });

  /// Crea una instancia de Usuario a partir de un JSON.
  ///
  /// Este método es útil para convertir la respuesta de la API en un objeto Dart.
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      primerNombre: json['primer_nombre'],
      primerApellido: json['primer_apellido'],
      fechaNacimiento: json['fecha_nacimiento'] != null
          ? DateTime.parse(json['fecha_nacimiento'])
          : null,
    );
  }

  /// Convierte la instancia de Usuario a un JSON.
  ///
  /// Este método es útil para enviar los datos del usuario a la API.
  Map<String, dynamic> toJson() {
    return {
      // La API no espera el ID en el cuerpo para crear o actualizar,
      // y el formato de fecha debe ser YYYY-MM-DD según ejemplos.
      'primer_nombre': primerNombre,
      'primer_apellido': primerApellido,
      'fecha_nacimiento': fechaNacimiento?.toIso8601String().split('T')[0],
    };
  }
}
