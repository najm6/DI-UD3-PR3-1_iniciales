class Raza {
  final String nombre;
  final String imagen;
  final String titulo;
  final String descripcion;
  final List<String> habilidades;
  final String origen;

  const Raza({
    required this.nombre,
    required this.imagen,
    required this.titulo,
    required this.descripcion,
    required this.habilidades,
    required this.origen,
  });

  factory Raza.fromJson(Map<String, dynamic> json) {
    final habilidadesJson = json['habilidades'] as List<dynamic>;

    return Raza(
      nombre: json['nombre'] as String,
      imagen: json['imagen'] as String,
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String,
      habilidades: habilidadesJson
          .map((habilidad) => habilidad as String)
          .toList(),
      origen: json['origen'] as String,
    );
  }
}
