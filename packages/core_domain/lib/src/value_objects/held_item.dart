import 'package:freezed_annotation/freezed_annotation.dart';

part 'held_item.freezed.dart';

/// Um item segurado por um Pokémon no time.
@freezed
class HeldItem with _$HeldItem {
  const factory HeldItem({
    /// Slug único do item (ex: 'life-orb'). Usado no Item Clause check.
    required String id,
    required String displayName,

    /// Descrição do efeito do item em batalha
    /// (ex: 'Aumenta o poder dos golpes em 30%, mas o usuário perde 10% do HP.').
    required String description,
  }) = _HeldItem;
}
