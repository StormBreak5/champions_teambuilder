import 'package:flutter/widgets.dart';

/// Constantes de raio de borda para consistência em Cards e Botões.
class ChampionsRadii {
  ChampionsRadii._();

  static const Radius smRadius = Radius.circular(4.0);
  static const Radius mdRadius = Radius.circular(8.0);
  static const Radius lgRadius = Radius.circular(12.0);
  static const Radius pillRadius = Radius.circular(999.0);

  static const BorderRadius sm = BorderRadius.all(smRadius);
  static const BorderRadius md = BorderRadius.all(mdRadius);
  static const BorderRadius lg = BorderRadius.all(lgRadius);
  static const BorderRadius pill = BorderRadius.all(pillRadius);
}
