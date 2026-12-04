import 'package:flutter/material.dart';

class AtributoMental {
  final String nombre;
  final int valor;
  final int maximo;
  final Color color;

  const AtributoMental({
    required this.nombre,
    required this.valor,
    required this.color,
    this.maximo = 20,
  });
}
