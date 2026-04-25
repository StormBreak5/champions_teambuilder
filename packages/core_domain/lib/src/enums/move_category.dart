/// Categoria de um golpe: Físico, Especial ou Status.
enum MoveCategory {
  physical,
  special,
  status;

  String get displayName => switch (this) {
        MoveCategory.physical => 'Físico',
        MoveCategory.special => 'Especial',
        MoveCategory.status => 'Status',
      };
}
