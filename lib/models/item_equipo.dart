class ItemEquipo {
  final String nombre;
  final String categoria;
  final String detalle;
  final String imagen;
  final int bonoInteligencia;
  final int bonoPercepcion;
  final int bonoVoluntad;

  const ItemEquipo({
    required this.nombre,
    required this.categoria,
    required this.detalle,
    required this.imagen,
    this.bonoInteligencia = 0,
    this.bonoPercepcion = 0,
    this.bonoVoluntad = 0,
  });

  String get subtitulo => '$categoria · $detalle';
}
