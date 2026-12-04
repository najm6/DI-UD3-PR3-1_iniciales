class ClaseData {
  final String id; // "Guardián", "Arcanista", "Explorador"
  final String nombre; // "Guerrero", "Mago", "Arquero"
  final String descripcion;
  final String ventaja;
  final int fuerza;
  final int destreza;
  final int constitucion;

  const ClaseData({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.ventaja,
    required this.fuerza,
    required this.destreza,
    required this.constitucion,
  });

  factory ClaseData.fromJson(Map<String, dynamic> json) {
    final bonus = json['bonificadores'] as Map<String, dynamic>;
    return ClaseData(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      ventaja: json['ventaja'] as String,
      fuerza: bonus['fuerza'] as int,
      destreza: bonus['destreza'] as int,
      constitucion: bonus['constitucion'] as int,
    );
  }

  // La imagen se busca por id, no por posición, porque en el JSON el orden es Guardián, Arcanista, Explorador.
  String get imagen => switch (id) {
    'Guardián' => 'assets/images/guardian.png',
    'Explorador' => 'assets/images/explorador.png',
    'Arcanista' => 'assets/images/arcanista.png',
    _ => '',
  };
}
