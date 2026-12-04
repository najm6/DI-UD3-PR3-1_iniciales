import '../models/item_equipo.dart';

/// Equipo que se puede elegir en la Pantalla 3.
/// (Antes era una lista privada dentro de Pantalla3; se ha movido aquí para
/// poder reutilizarla en los tests sin duplicar los datos.)
const List<ItemEquipo> equipoDisponible = [
  ItemEquipo(
    nombre: 'Arco de fresno',
    categoria: 'Arma',
    detalle: 'alcance medio',
    imagen: 'assets/images/ashwoodBowInTheTorchlitDungeon.png',
    bonoPercepcion: 2,
    bonoInteligencia: 1,
  ),
  ItemEquipo(
    nombre: 'Capa del vigía',
    categoria: 'Armadura',
    detalle: 'ligera',
    imagen: 'assets/images/watcherCloakInTheStoneKeep.png',
    bonoPercepcion: 1,
    bonoVoluntad: 2,
  ),
  ItemEquipo(
    nombre: 'Poción menor',
    categoria: 'Consumible',
    detalle: 'cura 4 PV',
    imagen: 'assets/images/minorHealingPotionCard.png',
    bonoInteligencia: 2,
    bonoVoluntad: 1,
  ),
];
