import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../models/raza.dart';
import '../widgets/screen_header.dart';
import 'pantalla2.dart';

class Pantalla1 extends StatefulWidget {
  const Pantalla1({super.key});

  @override
  State<Pantalla1> createState() => _Pantalla1State();
}

class _Pantalla1State extends State<Pantalla1> {
  final TextEditingController _nombreController = TextEditingController(
    text: 'Escribe el nombre del aventurero',
  );

  final TextEditingController _historiaController = TextEditingController(
    text: 'Ejemplo: Guardián de los antiguos nómadas, busca recuperar una reliquia perdida.',
  );

  List<Raza> _razas = [];
  Raza? _razaSeleccionada;
  bool _cargando = true;
  String? _mensajeError;

  @override
  void initState() {
    super.initState();
    _cargarRazas();
  }

  Future<void> _cargarRazas() async {
    try {
      final texto = await rootBundle.loadString('assets/data/razas.json');
      final razasCargadas = (jsonDecode(texto) as List<dynamic>)
          .map((elemento) => Raza.fromJson(elemento as Map<String, dynamic>))
          .toList();

      if (!mounted) return;

      setState(() {
        _razas = razasCargadas;

        if (_razas.isNotEmpty) {
          _razaSeleccionada = _razas.first;
        }

        _cargando = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _mensajeError = 'No se pudieron cargar las razas: $error';
        _cargando = false;
      });
    }
  }

  Widget _etiqueta(String texto) {
    return Text(
      texto,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 9,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _construirTarjetasRaza() {
    if (_cargando) {
      return const SizedBox(
        height: 76,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_mensajeError != null) {
      return Text(_mensajeError!);
    }

    if (_razas.isEmpty) {
      return const Text('No hay razas en el archivo JSON.');
    }

    return Row(
      children: List.generate(_razas.length, (indice) {
        final raza = _razas[indice];
        final seleccionada = _razaSeleccionada?.nombre == raza.nombre;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: indice == _razas.length - 1 ? 0 : 8,
            ),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _razaSeleccionada = raza;
                });
              },
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                  color: seleccionada ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: seleccionada ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        raza.imagen,
                        width: 30,
                        height: 30,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            width: 30,
                            height: 30,
                            child: Icon(Icons.person_outline, size: 18),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      raza.nombre,
                      style: TextStyle(
                        color: seleccionada
                            ? AppColors.surface
                            : Colors.black87,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      seleccionada ? 'ELEGIDA' : ' ',
                      style: const TextStyle(
                        color: AppColors.surface,
                        fontSize: 6,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _construirHabilidad(String texto) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        texto,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 7),
      ),
    );
  }

  Widget _construirPanelRaza(Raza raza) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primary,
            child: Text(
              raza.nombre[0],
              style: const TextStyle(
                color: AppColors.surface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  raza.titulo,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  raza.descripcion,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black54, fontSize: 8),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (raza.habilidades.isNotEmpty)
                      Expanded(child: _construirHabilidad(raza.habilidades[0])),
                    if (raza.habilidades.length > 1) ...[
                      const SizedBox(width: 6),
                      Expanded(child: _construirHabilidad(raza.habilidades[1])),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirPanelOrigen(Raza raza) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 15,
            backgroundColor: AppColors.softGreen,
            child: Icon(
              Icons.home_outlined,
              size: 15,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ORIGEN',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(raza.origen, style: const TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  void _siguiente() {
    final nombre = _nombreController.text.trim();
    final historia = _historiaController.text.trim();

    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe el nombre del aventurero.')),
      );
      return;
    }

    if (historia.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe una breve historia.')),
      );
      return;
    }

    if (_razaSeleccionada == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Pantalla2(
          nombrePersonaje: nombre,
          biografiaPersonaje: historia,
          razaPersonaje: _razaSeleccionada!,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _historiaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final raza = _razaSeleccionada;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const ScreenHeader(step: 1, stage: 'Identidad'),

                            const Text(
                              'FORJA TU HÉROE',
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text,
                              ),
                            ),

                            const Text(
                              'Dale nombre y origen a tu personaje.',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 9,
                              ),
                            ),

                            _etiqueta('NOMBRE DEL AVENTURERO'),

                            TextField(
                              controller: _nombreController,
                              style: const TextStyle(fontSize: 11),
                              decoration: const InputDecoration(),
                            ),

                            _etiqueta('BREVE HISTORIA'),

                            TextField(
                              controller: _historiaController,
                              minLines: 2,
                              maxLines: 2,
                              style: const TextStyle(fontSize: 9),
                              decoration: const InputDecoration(),
                            ),

                            _etiqueta('ELIGE UNA RAZA'),

                            _construirTarjetasRaza(),

                            if (raza != null) ...[
                              _construirPanelRaza(raza),
                              _construirPanelOrigen(raza),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 135,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: raza == null ? null : _siguiente,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    child: const Text(
                      'Siguiente: clase',
                      style: TextStyle(fontSize: 9),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
