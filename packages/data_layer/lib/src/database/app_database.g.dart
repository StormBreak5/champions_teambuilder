// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TeamsTableTable extends TeamsTable
    with TableInfo<$TeamsTableTable, TeamRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local_only'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    syncStatus,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'teams_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TeamRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TeamRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TeamRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}updated_at'],
          )!,
    );
  }

  @override
  $TeamsTableTable createAlias(String alias) {
    return $TeamsTableTable(attachedDatabase, alias);
  }
}

class TeamRow extends DataClass implements Insertable<TeamRow> {
  final String id;
  final String name;

  /// Estado de sincronização: 'local_only' | 'pending_sync' | 'synced'
  final String syncStatus;
  final int createdAt;
  final int updatedAt;
  const TeamRow({
    required this.id,
    required this.name,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  TeamsTableCompanion toCompanion(bool nullToAbsent) {
    return TeamsTableCompanion(
      id: Value(id),
      name: Value(name),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TeamRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TeamRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  TeamRow copyWith({
    String? id,
    String? name,
    String? syncStatus,
    int? createdAt,
    int? updatedAt,
  }) => TeamRow(
    id: id ?? this.id,
    name: name ?? this.name,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TeamRow copyWithCompanion(TeamsTableCompanion data) {
    return TeamRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TeamRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, syncStatus, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TeamRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TeamsTableCompanion extends UpdateCompanion<TeamRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> syncStatus;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const TeamsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TeamsTableCompanion.insert({
    required String id,
    required String name,
    this.syncStatus = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TeamRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? syncStatus,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TeamsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? syncStatus,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return TeamsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TeamMembersTableTable extends TeamMembersTable
    with TableInfo<$TeamMembersTableTable, TeamMemberRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamMembersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teamIdMeta = const VerificationMeta('teamId');
  @override
  late final GeneratedColumn<String> teamId = GeneratedColumn<String>(
    'team_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesDexMeta = const VerificationMeta(
    'speciesDex',
  );
  @override
  late final GeneratedColumn<int> speciesDex = GeneratedColumn<int>(
    'species_dex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _natureMeta = const VerificationMeta('nature');
  @override
  late final GeneratedColumn<String> nature = GeneratedColumn<String>(
    'nature',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spHpMeta = const VerificationMeta('spHp');
  @override
  late final GeneratedColumn<int> spHp = GeneratedColumn<int>(
    'sp_hp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spAttackMeta = const VerificationMeta(
    'spAttack',
  );
  @override
  late final GeneratedColumn<int> spAttack = GeneratedColumn<int>(
    'sp_attack',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spDefenseMeta = const VerificationMeta(
    'spDefense',
  );
  @override
  late final GeneratedColumn<int> spDefense = GeneratedColumn<int>(
    'sp_defense',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spSpAtkMeta = const VerificationMeta(
    'spSpAtk',
  );
  @override
  late final GeneratedColumn<int> spSpAtk = GeneratedColumn<int>(
    'sp_sp_atk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spSpDefMeta = const VerificationMeta(
    'spSpDef',
  );
  @override
  late final GeneratedColumn<int> spSpDef = GeneratedColumn<int>(
    'sp_sp_def',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spSpeedMeta = const VerificationMeta(
    'spSpeed',
  );
  @override
  late final GeneratedColumn<int> spSpeed = GeneratedColumn<int>(
    'sp_speed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _heldItemIdMeta = const VerificationMeta(
    'heldItemId',
  );
  @override
  late final GeneratedColumn<String> heldItemId = GeneratedColumn<String>(
    'held_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heldItemNameMeta = const VerificationMeta(
    'heldItemName',
  );
  @override
  late final GeneratedColumn<String> heldItemName = GeneratedColumn<String>(
    'held_item_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heldItemDescriptionMeta =
      const VerificationMeta('heldItemDescription');
  @override
  late final GeneratedColumn<String> heldItemDescription =
      GeneratedColumn<String>(
        'held_item_description',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    teamId,
    speciesDex,
    nature,
    spHp,
    spAttack,
    spDefense,
    spSpAtk,
    spSpDef,
    spSpeed,
    heldItemId,
    heldItemName,
    heldItemDescription,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'team_members_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TeamMemberRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('team_id')) {
      context.handle(
        _teamIdMeta,
        teamId.isAcceptableOrUnknown(data['team_id']!, _teamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_teamIdMeta);
    }
    if (data.containsKey('species_dex')) {
      context.handle(
        _speciesDexMeta,
        speciesDex.isAcceptableOrUnknown(data['species_dex']!, _speciesDexMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesDexMeta);
    }
    if (data.containsKey('nature')) {
      context.handle(
        _natureMeta,
        nature.isAcceptableOrUnknown(data['nature']!, _natureMeta),
      );
    } else if (isInserting) {
      context.missing(_natureMeta);
    }
    if (data.containsKey('sp_hp')) {
      context.handle(
        _spHpMeta,
        spHp.isAcceptableOrUnknown(data['sp_hp']!, _spHpMeta),
      );
    }
    if (data.containsKey('sp_attack')) {
      context.handle(
        _spAttackMeta,
        spAttack.isAcceptableOrUnknown(data['sp_attack']!, _spAttackMeta),
      );
    }
    if (data.containsKey('sp_defense')) {
      context.handle(
        _spDefenseMeta,
        spDefense.isAcceptableOrUnknown(data['sp_defense']!, _spDefenseMeta),
      );
    }
    if (data.containsKey('sp_sp_atk')) {
      context.handle(
        _spSpAtkMeta,
        spSpAtk.isAcceptableOrUnknown(data['sp_sp_atk']!, _spSpAtkMeta),
      );
    }
    if (data.containsKey('sp_sp_def')) {
      context.handle(
        _spSpDefMeta,
        spSpDef.isAcceptableOrUnknown(data['sp_sp_def']!, _spSpDefMeta),
      );
    }
    if (data.containsKey('sp_speed')) {
      context.handle(
        _spSpeedMeta,
        spSpeed.isAcceptableOrUnknown(data['sp_speed']!, _spSpeedMeta),
      );
    }
    if (data.containsKey('held_item_id')) {
      context.handle(
        _heldItemIdMeta,
        heldItemId.isAcceptableOrUnknown(
          data['held_item_id']!,
          _heldItemIdMeta,
        ),
      );
    }
    if (data.containsKey('held_item_name')) {
      context.handle(
        _heldItemNameMeta,
        heldItemName.isAcceptableOrUnknown(
          data['held_item_name']!,
          _heldItemNameMeta,
        ),
      );
    }
    if (data.containsKey('held_item_description')) {
      context.handle(
        _heldItemDescriptionMeta,
        heldItemDescription.isAcceptableOrUnknown(
          data['held_item_description']!,
          _heldItemDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TeamMemberRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TeamMemberRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      teamId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}team_id'],
          )!,
      speciesDex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}species_dex'],
          )!,
      nature:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}nature'],
          )!,
      spHp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_hp'],
          )!,
      spAttack:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_attack'],
          )!,
      spDefense:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_defense'],
          )!,
      spSpAtk:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_sp_atk'],
          )!,
      spSpDef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_sp_def'],
          )!,
      spSpeed:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sp_speed'],
          )!,
      heldItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}held_item_id'],
      ),
      heldItemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}held_item_name'],
      ),
      heldItemDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}held_item_description'],
      ),
      sortOrder:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_order'],
          )!,
    );
  }

  @override
  $TeamMembersTableTable createAlias(String alias) {
    return $TeamMembersTableTable(attachedDatabase, alias);
  }
}

class TeamMemberRow extends DataClass implements Insertable<TeamMemberRow> {
  final String id;
  final String teamId;
  final int speciesDex;
  final String nature;
  final int spHp;
  final int spAttack;
  final int spDefense;
  final int spSpAtk;
  final int spSpDef;
  final int spSpeed;
  final String? heldItemId;
  final String? heldItemName;
  final String? heldItemDescription;
  final int sortOrder;
  const TeamMemberRow({
    required this.id,
    required this.teamId,
    required this.speciesDex,
    required this.nature,
    required this.spHp,
    required this.spAttack,
    required this.spDefense,
    required this.spSpAtk,
    required this.spSpDef,
    required this.spSpeed,
    this.heldItemId,
    this.heldItemName,
    this.heldItemDescription,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['team_id'] = Variable<String>(teamId);
    map['species_dex'] = Variable<int>(speciesDex);
    map['nature'] = Variable<String>(nature);
    map['sp_hp'] = Variable<int>(spHp);
    map['sp_attack'] = Variable<int>(spAttack);
    map['sp_defense'] = Variable<int>(spDefense);
    map['sp_sp_atk'] = Variable<int>(spSpAtk);
    map['sp_sp_def'] = Variable<int>(spSpDef);
    map['sp_speed'] = Variable<int>(spSpeed);
    if (!nullToAbsent || heldItemId != null) {
      map['held_item_id'] = Variable<String>(heldItemId);
    }
    if (!nullToAbsent || heldItemName != null) {
      map['held_item_name'] = Variable<String>(heldItemName);
    }
    if (!nullToAbsent || heldItemDescription != null) {
      map['held_item_description'] = Variable<String>(heldItemDescription);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TeamMembersTableCompanion toCompanion(bool nullToAbsent) {
    return TeamMembersTableCompanion(
      id: Value(id),
      teamId: Value(teamId),
      speciesDex: Value(speciesDex),
      nature: Value(nature),
      spHp: Value(spHp),
      spAttack: Value(spAttack),
      spDefense: Value(spDefense),
      spSpAtk: Value(spSpAtk),
      spSpDef: Value(spSpDef),
      spSpeed: Value(spSpeed),
      heldItemId:
          heldItemId == null && nullToAbsent
              ? const Value.absent()
              : Value(heldItemId),
      heldItemName:
          heldItemName == null && nullToAbsent
              ? const Value.absent()
              : Value(heldItemName),
      heldItemDescription:
          heldItemDescription == null && nullToAbsent
              ? const Value.absent()
              : Value(heldItemDescription),
      sortOrder: Value(sortOrder),
    );
  }

  factory TeamMemberRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TeamMemberRow(
      id: serializer.fromJson<String>(json['id']),
      teamId: serializer.fromJson<String>(json['teamId']),
      speciesDex: serializer.fromJson<int>(json['speciesDex']),
      nature: serializer.fromJson<String>(json['nature']),
      spHp: serializer.fromJson<int>(json['spHp']),
      spAttack: serializer.fromJson<int>(json['spAttack']),
      spDefense: serializer.fromJson<int>(json['spDefense']),
      spSpAtk: serializer.fromJson<int>(json['spSpAtk']),
      spSpDef: serializer.fromJson<int>(json['spSpDef']),
      spSpeed: serializer.fromJson<int>(json['spSpeed']),
      heldItemId: serializer.fromJson<String?>(json['heldItemId']),
      heldItemName: serializer.fromJson<String?>(json['heldItemName']),
      heldItemDescription: serializer.fromJson<String?>(
        json['heldItemDescription'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'teamId': serializer.toJson<String>(teamId),
      'speciesDex': serializer.toJson<int>(speciesDex),
      'nature': serializer.toJson<String>(nature),
      'spHp': serializer.toJson<int>(spHp),
      'spAttack': serializer.toJson<int>(spAttack),
      'spDefense': serializer.toJson<int>(spDefense),
      'spSpAtk': serializer.toJson<int>(spSpAtk),
      'spSpDef': serializer.toJson<int>(spSpDef),
      'spSpeed': serializer.toJson<int>(spSpeed),
      'heldItemId': serializer.toJson<String?>(heldItemId),
      'heldItemName': serializer.toJson<String?>(heldItemName),
      'heldItemDescription': serializer.toJson<String?>(heldItemDescription),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TeamMemberRow copyWith({
    String? id,
    String? teamId,
    int? speciesDex,
    String? nature,
    int? spHp,
    int? spAttack,
    int? spDefense,
    int? spSpAtk,
    int? spSpDef,
    int? spSpeed,
    Value<String?> heldItemId = const Value.absent(),
    Value<String?> heldItemName = const Value.absent(),
    Value<String?> heldItemDescription = const Value.absent(),
    int? sortOrder,
  }) => TeamMemberRow(
    id: id ?? this.id,
    teamId: teamId ?? this.teamId,
    speciesDex: speciesDex ?? this.speciesDex,
    nature: nature ?? this.nature,
    spHp: spHp ?? this.spHp,
    spAttack: spAttack ?? this.spAttack,
    spDefense: spDefense ?? this.spDefense,
    spSpAtk: spSpAtk ?? this.spSpAtk,
    spSpDef: spSpDef ?? this.spSpDef,
    spSpeed: spSpeed ?? this.spSpeed,
    heldItemId: heldItemId.present ? heldItemId.value : this.heldItemId,
    heldItemName: heldItemName.present ? heldItemName.value : this.heldItemName,
    heldItemDescription:
        heldItemDescription.present
            ? heldItemDescription.value
            : this.heldItemDescription,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TeamMemberRow copyWithCompanion(TeamMembersTableCompanion data) {
    return TeamMemberRow(
      id: data.id.present ? data.id.value : this.id,
      teamId: data.teamId.present ? data.teamId.value : this.teamId,
      speciesDex:
          data.speciesDex.present ? data.speciesDex.value : this.speciesDex,
      nature: data.nature.present ? data.nature.value : this.nature,
      spHp: data.spHp.present ? data.spHp.value : this.spHp,
      spAttack: data.spAttack.present ? data.spAttack.value : this.spAttack,
      spDefense: data.spDefense.present ? data.spDefense.value : this.spDefense,
      spSpAtk: data.spSpAtk.present ? data.spSpAtk.value : this.spSpAtk,
      spSpDef: data.spSpDef.present ? data.spSpDef.value : this.spSpDef,
      spSpeed: data.spSpeed.present ? data.spSpeed.value : this.spSpeed,
      heldItemId:
          data.heldItemId.present ? data.heldItemId.value : this.heldItemId,
      heldItemName:
          data.heldItemName.present
              ? data.heldItemName.value
              : this.heldItemName,
      heldItemDescription:
          data.heldItemDescription.present
              ? data.heldItemDescription.value
              : this.heldItemDescription,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TeamMemberRow(')
          ..write('id: $id, ')
          ..write('teamId: $teamId, ')
          ..write('speciesDex: $speciesDex, ')
          ..write('nature: $nature, ')
          ..write('spHp: $spHp, ')
          ..write('spAttack: $spAttack, ')
          ..write('spDefense: $spDefense, ')
          ..write('spSpAtk: $spSpAtk, ')
          ..write('spSpDef: $spSpDef, ')
          ..write('spSpeed: $spSpeed, ')
          ..write('heldItemId: $heldItemId, ')
          ..write('heldItemName: $heldItemName, ')
          ..write('heldItemDescription: $heldItemDescription, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    teamId,
    speciesDex,
    nature,
    spHp,
    spAttack,
    spDefense,
    spSpAtk,
    spSpDef,
    spSpeed,
    heldItemId,
    heldItemName,
    heldItemDescription,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TeamMemberRow &&
          other.id == this.id &&
          other.teamId == this.teamId &&
          other.speciesDex == this.speciesDex &&
          other.nature == this.nature &&
          other.spHp == this.spHp &&
          other.spAttack == this.spAttack &&
          other.spDefense == this.spDefense &&
          other.spSpAtk == this.spSpAtk &&
          other.spSpDef == this.spSpDef &&
          other.spSpeed == this.spSpeed &&
          other.heldItemId == this.heldItemId &&
          other.heldItemName == this.heldItemName &&
          other.heldItemDescription == this.heldItemDescription &&
          other.sortOrder == this.sortOrder);
}

class TeamMembersTableCompanion extends UpdateCompanion<TeamMemberRow> {
  final Value<String> id;
  final Value<String> teamId;
  final Value<int> speciesDex;
  final Value<String> nature;
  final Value<int> spHp;
  final Value<int> spAttack;
  final Value<int> spDefense;
  final Value<int> spSpAtk;
  final Value<int> spSpDef;
  final Value<int> spSpeed;
  final Value<String?> heldItemId;
  final Value<String?> heldItemName;
  final Value<String?> heldItemDescription;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TeamMembersTableCompanion({
    this.id = const Value.absent(),
    this.teamId = const Value.absent(),
    this.speciesDex = const Value.absent(),
    this.nature = const Value.absent(),
    this.spHp = const Value.absent(),
    this.spAttack = const Value.absent(),
    this.spDefense = const Value.absent(),
    this.spSpAtk = const Value.absent(),
    this.spSpDef = const Value.absent(),
    this.spSpeed = const Value.absent(),
    this.heldItemId = const Value.absent(),
    this.heldItemName = const Value.absent(),
    this.heldItemDescription = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TeamMembersTableCompanion.insert({
    required String id,
    required String teamId,
    required int speciesDex,
    required String nature,
    this.spHp = const Value.absent(),
    this.spAttack = const Value.absent(),
    this.spDefense = const Value.absent(),
    this.spSpAtk = const Value.absent(),
    this.spSpDef = const Value.absent(),
    this.spSpeed = const Value.absent(),
    this.heldItemId = const Value.absent(),
    this.heldItemName = const Value.absent(),
    this.heldItemDescription = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       teamId = Value(teamId),
       speciesDex = Value(speciesDex),
       nature = Value(nature),
       sortOrder = Value(sortOrder);
  static Insertable<TeamMemberRow> custom({
    Expression<String>? id,
    Expression<String>? teamId,
    Expression<int>? speciesDex,
    Expression<String>? nature,
    Expression<int>? spHp,
    Expression<int>? spAttack,
    Expression<int>? spDefense,
    Expression<int>? spSpAtk,
    Expression<int>? spSpDef,
    Expression<int>? spSpeed,
    Expression<String>? heldItemId,
    Expression<String>? heldItemName,
    Expression<String>? heldItemDescription,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (teamId != null) 'team_id': teamId,
      if (speciesDex != null) 'species_dex': speciesDex,
      if (nature != null) 'nature': nature,
      if (spHp != null) 'sp_hp': spHp,
      if (spAttack != null) 'sp_attack': spAttack,
      if (spDefense != null) 'sp_defense': spDefense,
      if (spSpAtk != null) 'sp_sp_atk': spSpAtk,
      if (spSpDef != null) 'sp_sp_def': spSpDef,
      if (spSpeed != null) 'sp_speed': spSpeed,
      if (heldItemId != null) 'held_item_id': heldItemId,
      if (heldItemName != null) 'held_item_name': heldItemName,
      if (heldItemDescription != null)
        'held_item_description': heldItemDescription,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TeamMembersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? teamId,
    Value<int>? speciesDex,
    Value<String>? nature,
    Value<int>? spHp,
    Value<int>? spAttack,
    Value<int>? spDefense,
    Value<int>? spSpAtk,
    Value<int>? spSpDef,
    Value<int>? spSpeed,
    Value<String?>? heldItemId,
    Value<String?>? heldItemName,
    Value<String?>? heldItemDescription,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TeamMembersTableCompanion(
      id: id ?? this.id,
      teamId: teamId ?? this.teamId,
      speciesDex: speciesDex ?? this.speciesDex,
      nature: nature ?? this.nature,
      spHp: spHp ?? this.spHp,
      spAttack: spAttack ?? this.spAttack,
      spDefense: spDefense ?? this.spDefense,
      spSpAtk: spSpAtk ?? this.spSpAtk,
      spSpDef: spSpDef ?? this.spSpDef,
      spSpeed: spSpeed ?? this.spSpeed,
      heldItemId: heldItemId ?? this.heldItemId,
      heldItemName: heldItemName ?? this.heldItemName,
      heldItemDescription: heldItemDescription ?? this.heldItemDescription,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (teamId.present) {
      map['team_id'] = Variable<String>(teamId.value);
    }
    if (speciesDex.present) {
      map['species_dex'] = Variable<int>(speciesDex.value);
    }
    if (nature.present) {
      map['nature'] = Variable<String>(nature.value);
    }
    if (spHp.present) {
      map['sp_hp'] = Variable<int>(spHp.value);
    }
    if (spAttack.present) {
      map['sp_attack'] = Variable<int>(spAttack.value);
    }
    if (spDefense.present) {
      map['sp_defense'] = Variable<int>(spDefense.value);
    }
    if (spSpAtk.present) {
      map['sp_sp_atk'] = Variable<int>(spSpAtk.value);
    }
    if (spSpDef.present) {
      map['sp_sp_def'] = Variable<int>(spSpDef.value);
    }
    if (spSpeed.present) {
      map['sp_speed'] = Variable<int>(spSpeed.value);
    }
    if (heldItemId.present) {
      map['held_item_id'] = Variable<String>(heldItemId.value);
    }
    if (heldItemName.present) {
      map['held_item_name'] = Variable<String>(heldItemName.value);
    }
    if (heldItemDescription.present) {
      map['held_item_description'] = Variable<String>(
        heldItemDescription.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamMembersTableCompanion(')
          ..write('id: $id, ')
          ..write('teamId: $teamId, ')
          ..write('speciesDex: $speciesDex, ')
          ..write('nature: $nature, ')
          ..write('spHp: $spHp, ')
          ..write('spAttack: $spAttack, ')
          ..write('spDefense: $spDefense, ')
          ..write('spSpAtk: $spSpAtk, ')
          ..write('spSpDef: $spSpDef, ')
          ..write('spSpeed: $spSpeed, ')
          ..write('heldItemId: $heldItemId, ')
          ..write('heldItemName: $heldItemName, ')
          ..write('heldItemDescription: $heldItemDescription, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemberMovesTableTable extends MemberMovesTable
    with TableInfo<$MemberMovesTableTable, MemberMoveRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemberMovesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moveIdMeta = const VerificationMeta('moveId');
  @override
  late final GeneratedColumn<String> moveId = GeneratedColumn<String>(
    'move_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ppMeta = const VerificationMeta('pp');
  @override
  late final GeneratedColumn<int> pp = GeneratedColumn<int>(
    'pp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _powerMeta = const VerificationMeta('power');
  @override
  late final GeneratedColumn<int> power = GeneratedColumn<int>(
    'power',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<int> accuracy = GeneratedColumn<int>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memberId,
    moveId,
    displayName,
    type,
    category,
    pp,
    power,
    accuracy,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_moves_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberMoveRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('move_id')) {
      context.handle(
        _moveIdMeta,
        moveId.isAcceptableOrUnknown(data['move_id']!, _moveIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moveIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('pp')) {
      context.handle(_ppMeta, pp.isAcceptableOrUnknown(data['pp']!, _ppMeta));
    } else if (isInserting) {
      context.missing(_ppMeta);
    }
    if (data.containsKey('power')) {
      context.handle(
        _powerMeta,
        power.isAcceptableOrUnknown(data['power']!, _powerMeta),
      );
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MemberMoveRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberMoveRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      memberId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}member_id'],
          )!,
      moveId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}move_id'],
          )!,
      displayName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}display_name'],
          )!,
      type:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}type'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      pp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}pp'],
          )!,
      power:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}power'],
          )!,
      accuracy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}accuracy'],
          )!,
      sortOrder:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_order'],
          )!,
    );
  }

  @override
  $MemberMovesTableTable createAlias(String alias) {
    return $MemberMovesTableTable(attachedDatabase, alias);
  }
}

class MemberMoveRow extends DataClass implements Insertable<MemberMoveRow> {
  final String id;
  final String memberId;
  final String moveId;
  final String displayName;
  final String type;
  final String category;
  final int pp;
  final int power;
  final int accuracy;
  final int sortOrder;
  const MemberMoveRow({
    required this.id,
    required this.memberId,
    required this.moveId,
    required this.displayName,
    required this.type,
    required this.category,
    required this.pp,
    required this.power,
    required this.accuracy,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['member_id'] = Variable<String>(memberId);
    map['move_id'] = Variable<String>(moveId);
    map['display_name'] = Variable<String>(displayName);
    map['type'] = Variable<String>(type);
    map['category'] = Variable<String>(category);
    map['pp'] = Variable<int>(pp);
    map['power'] = Variable<int>(power);
    map['accuracy'] = Variable<int>(accuracy);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  MemberMovesTableCompanion toCompanion(bool nullToAbsent) {
    return MemberMovesTableCompanion(
      id: Value(id),
      memberId: Value(memberId),
      moveId: Value(moveId),
      displayName: Value(displayName),
      type: Value(type),
      category: Value(category),
      pp: Value(pp),
      power: Value(power),
      accuracy: Value(accuracy),
      sortOrder: Value(sortOrder),
    );
  }

  factory MemberMoveRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberMoveRow(
      id: serializer.fromJson<String>(json['id']),
      memberId: serializer.fromJson<String>(json['memberId']),
      moveId: serializer.fromJson<String>(json['moveId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      type: serializer.fromJson<String>(json['type']),
      category: serializer.fromJson<String>(json['category']),
      pp: serializer.fromJson<int>(json['pp']),
      power: serializer.fromJson<int>(json['power']),
      accuracy: serializer.fromJson<int>(json['accuracy']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'memberId': serializer.toJson<String>(memberId),
      'moveId': serializer.toJson<String>(moveId),
      'displayName': serializer.toJson<String>(displayName),
      'type': serializer.toJson<String>(type),
      'category': serializer.toJson<String>(category),
      'pp': serializer.toJson<int>(pp),
      'power': serializer.toJson<int>(power),
      'accuracy': serializer.toJson<int>(accuracy),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  MemberMoveRow copyWith({
    String? id,
    String? memberId,
    String? moveId,
    String? displayName,
    String? type,
    String? category,
    int? pp,
    int? power,
    int? accuracy,
    int? sortOrder,
  }) => MemberMoveRow(
    id: id ?? this.id,
    memberId: memberId ?? this.memberId,
    moveId: moveId ?? this.moveId,
    displayName: displayName ?? this.displayName,
    type: type ?? this.type,
    category: category ?? this.category,
    pp: pp ?? this.pp,
    power: power ?? this.power,
    accuracy: accuracy ?? this.accuracy,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  MemberMoveRow copyWithCompanion(MemberMovesTableCompanion data) {
    return MemberMoveRow(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      moveId: data.moveId.present ? data.moveId.value : this.moveId,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      type: data.type.present ? data.type.value : this.type,
      category: data.category.present ? data.category.value : this.category,
      pp: data.pp.present ? data.pp.value : this.pp,
      power: data.power.present ? data.power.value : this.power,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberMoveRow(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('moveId: $moveId, ')
          ..write('displayName: $displayName, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('pp: $pp, ')
          ..write('power: $power, ')
          ..write('accuracy: $accuracy, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    memberId,
    moveId,
    displayName,
    type,
    category,
    pp,
    power,
    accuracy,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberMoveRow &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.moveId == this.moveId &&
          other.displayName == this.displayName &&
          other.type == this.type &&
          other.category == this.category &&
          other.pp == this.pp &&
          other.power == this.power &&
          other.accuracy == this.accuracy &&
          other.sortOrder == this.sortOrder);
}

class MemberMovesTableCompanion extends UpdateCompanion<MemberMoveRow> {
  final Value<String> id;
  final Value<String> memberId;
  final Value<String> moveId;
  final Value<String> displayName;
  final Value<String> type;
  final Value<String> category;
  final Value<int> pp;
  final Value<int> power;
  final Value<int> accuracy;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const MemberMovesTableCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.moveId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.type = const Value.absent(),
    this.category = const Value.absent(),
    this.pp = const Value.absent(),
    this.power = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemberMovesTableCompanion.insert({
    required String id,
    required String memberId,
    required String moveId,
    required String displayName,
    required String type,
    required String category,
    required int pp,
    this.power = const Value.absent(),
    this.accuracy = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       memberId = Value(memberId),
       moveId = Value(moveId),
       displayName = Value(displayName),
       type = Value(type),
       category = Value(category),
       pp = Value(pp),
       sortOrder = Value(sortOrder);
  static Insertable<MemberMoveRow> custom({
    Expression<String>? id,
    Expression<String>? memberId,
    Expression<String>? moveId,
    Expression<String>? displayName,
    Expression<String>? type,
    Expression<String>? category,
    Expression<int>? pp,
    Expression<int>? power,
    Expression<int>? accuracy,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (moveId != null) 'move_id': moveId,
      if (displayName != null) 'display_name': displayName,
      if (type != null) 'type': type,
      if (category != null) 'category': category,
      if (pp != null) 'pp': pp,
      if (power != null) 'power': power,
      if (accuracy != null) 'accuracy': accuracy,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemberMovesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? memberId,
    Value<String>? moveId,
    Value<String>? displayName,
    Value<String>? type,
    Value<String>? category,
    Value<int>? pp,
    Value<int>? power,
    Value<int>? accuracy,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return MemberMovesTableCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      moveId: moveId ?? this.moveId,
      displayName: displayName ?? this.displayName,
      type: type ?? this.type,
      category: category ?? this.category,
      pp: pp ?? this.pp,
      power: power ?? this.power,
      accuracy: accuracy ?? this.accuracy,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (moveId.present) {
      map['move_id'] = Variable<String>(moveId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (pp.present) {
      map['pp'] = Variable<int>(pp.value);
    }
    if (power.present) {
      map['power'] = Variable<int>(power.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<int>(accuracy.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberMovesTableCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('moveId: $moveId, ')
          ..write('displayName: $displayName, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('pp: $pp, ')
          ..write('power: $power, ')
          ..write('accuracy: $accuracy, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PokemonCacheTableTable extends PokemonCacheTable
    with TableInfo<$PokemonCacheTableTable, PokemonCacheRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonCacheTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dexNumberMeta = const VerificationMeta(
    'dexNumber',
  );
  @override
  late final GeneratedColumn<int> dexNumber = GeneratedColumn<int>(
    'dex_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseHpMeta = const VerificationMeta('baseHp');
  @override
  late final GeneratedColumn<int> baseHp = GeneratedColumn<int>(
    'base_hp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseAttackMeta = const VerificationMeta(
    'baseAttack',
  );
  @override
  late final GeneratedColumn<int> baseAttack = GeneratedColumn<int>(
    'base_attack',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseDefenseMeta = const VerificationMeta(
    'baseDefense',
  );
  @override
  late final GeneratedColumn<int> baseDefense = GeneratedColumn<int>(
    'base_defense',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseSpAtkMeta = const VerificationMeta(
    'baseSpAtk',
  );
  @override
  late final GeneratedColumn<int> baseSpAtk = GeneratedColumn<int>(
    'base_sp_atk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseSpDefMeta = const VerificationMeta(
    'baseSpDef',
  );
  @override
  late final GeneratedColumn<int> baseSpDef = GeneratedColumn<int>(
    'base_sp_def',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseSpeedMeta = const VerificationMeta(
    'baseSpeed',
  );
  @override
  late final GeneratedColumn<int> baseSpeed = GeneratedColumn<int>(
    'base_speed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _learnsetJsonMeta = const VerificationMeta(
    'learnsetJson',
  );
  @override
  late final GeneratedColumn<String> learnsetJson = GeneratedColumn<String>(
    'learnset_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<int> cachedAt = GeneratedColumn<int>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dexNumber,
    name,
    baseHp,
    baseAttack,
    baseDefense,
    baseSpAtk,
    baseSpDef,
    baseSpeed,
    learnsetJson,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_cache_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonCacheRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dex_number')) {
      context.handle(
        _dexNumberMeta,
        dexNumber.isAcceptableOrUnknown(data['dex_number']!, _dexNumberMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('base_hp')) {
      context.handle(
        _baseHpMeta,
        baseHp.isAcceptableOrUnknown(data['base_hp']!, _baseHpMeta),
      );
    } else if (isInserting) {
      context.missing(_baseHpMeta);
    }
    if (data.containsKey('base_attack')) {
      context.handle(
        _baseAttackMeta,
        baseAttack.isAcceptableOrUnknown(data['base_attack']!, _baseAttackMeta),
      );
    } else if (isInserting) {
      context.missing(_baseAttackMeta);
    }
    if (data.containsKey('base_defense')) {
      context.handle(
        _baseDefenseMeta,
        baseDefense.isAcceptableOrUnknown(
          data['base_defense']!,
          _baseDefenseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseDefenseMeta);
    }
    if (data.containsKey('base_sp_atk')) {
      context.handle(
        _baseSpAtkMeta,
        baseSpAtk.isAcceptableOrUnknown(data['base_sp_atk']!, _baseSpAtkMeta),
      );
    } else if (isInserting) {
      context.missing(_baseSpAtkMeta);
    }
    if (data.containsKey('base_sp_def')) {
      context.handle(
        _baseSpDefMeta,
        baseSpDef.isAcceptableOrUnknown(data['base_sp_def']!, _baseSpDefMeta),
      );
    } else if (isInserting) {
      context.missing(_baseSpDefMeta);
    }
    if (data.containsKey('base_speed')) {
      context.handle(
        _baseSpeedMeta,
        baseSpeed.isAcceptableOrUnknown(data['base_speed']!, _baseSpeedMeta),
      );
    } else if (isInserting) {
      context.missing(_baseSpeedMeta);
    }
    if (data.containsKey('learnset_json')) {
      context.handle(
        _learnsetJsonMeta,
        learnsetJson.isAcceptableOrUnknown(
          data['learnset_json']!,
          _learnsetJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_learnsetJsonMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dexNumber};
  @override
  PokemonCacheRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonCacheRow(
      dexNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}dex_number'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      baseHp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_hp'],
          )!,
      baseAttack:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_attack'],
          )!,
      baseDefense:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_defense'],
          )!,
      baseSpAtk:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_sp_atk'],
          )!,
      baseSpDef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_sp_def'],
          )!,
      baseSpeed:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_speed'],
          )!,
      learnsetJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}learnset_json'],
          )!,
      cachedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}cached_at'],
          )!,
    );
  }

  @override
  $PokemonCacheTableTable createAlias(String alias) {
    return $PokemonCacheTableTable(attachedDatabase, alias);
  }
}

class PokemonCacheRow extends DataClass implements Insertable<PokemonCacheRow> {
  final int dexNumber;
  final String name;
  final int baseHp;
  final int baseAttack;
  final int baseDefense;
  final int baseSpAtk;
  final int baseSpDef;
  final int baseSpeed;

  /// Learnset filtrado (scarlet-violet, métodos: level-up/machine/egg).
  /// Armazenado como JSON array de slugs: '["flamethrower","earthquake",...]'
  final String learnsetJson;

  /// Epoch ms — TTL de 7 dias para revalidar contra a PokéAPI.
  final int cachedAt;
  const PokemonCacheRow({
    required this.dexNumber,
    required this.name,
    required this.baseHp,
    required this.baseAttack,
    required this.baseDefense,
    required this.baseSpAtk,
    required this.baseSpDef,
    required this.baseSpeed,
    required this.learnsetJson,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dex_number'] = Variable<int>(dexNumber);
    map['name'] = Variable<String>(name);
    map['base_hp'] = Variable<int>(baseHp);
    map['base_attack'] = Variable<int>(baseAttack);
    map['base_defense'] = Variable<int>(baseDefense);
    map['base_sp_atk'] = Variable<int>(baseSpAtk);
    map['base_sp_def'] = Variable<int>(baseSpDef);
    map['base_speed'] = Variable<int>(baseSpeed);
    map['learnset_json'] = Variable<String>(learnsetJson);
    map['cached_at'] = Variable<int>(cachedAt);
    return map;
  }

  PokemonCacheTableCompanion toCompanion(bool nullToAbsent) {
    return PokemonCacheTableCompanion(
      dexNumber: Value(dexNumber),
      name: Value(name),
      baseHp: Value(baseHp),
      baseAttack: Value(baseAttack),
      baseDefense: Value(baseDefense),
      baseSpAtk: Value(baseSpAtk),
      baseSpDef: Value(baseSpDef),
      baseSpeed: Value(baseSpeed),
      learnsetJson: Value(learnsetJson),
      cachedAt: Value(cachedAt),
    );
  }

  factory PokemonCacheRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonCacheRow(
      dexNumber: serializer.fromJson<int>(json['dexNumber']),
      name: serializer.fromJson<String>(json['name']),
      baseHp: serializer.fromJson<int>(json['baseHp']),
      baseAttack: serializer.fromJson<int>(json['baseAttack']),
      baseDefense: serializer.fromJson<int>(json['baseDefense']),
      baseSpAtk: serializer.fromJson<int>(json['baseSpAtk']),
      baseSpDef: serializer.fromJson<int>(json['baseSpDef']),
      baseSpeed: serializer.fromJson<int>(json['baseSpeed']),
      learnsetJson: serializer.fromJson<String>(json['learnsetJson']),
      cachedAt: serializer.fromJson<int>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dexNumber': serializer.toJson<int>(dexNumber),
      'name': serializer.toJson<String>(name),
      'baseHp': serializer.toJson<int>(baseHp),
      'baseAttack': serializer.toJson<int>(baseAttack),
      'baseDefense': serializer.toJson<int>(baseDefense),
      'baseSpAtk': serializer.toJson<int>(baseSpAtk),
      'baseSpDef': serializer.toJson<int>(baseSpDef),
      'baseSpeed': serializer.toJson<int>(baseSpeed),
      'learnsetJson': serializer.toJson<String>(learnsetJson),
      'cachedAt': serializer.toJson<int>(cachedAt),
    };
  }

  PokemonCacheRow copyWith({
    int? dexNumber,
    String? name,
    int? baseHp,
    int? baseAttack,
    int? baseDefense,
    int? baseSpAtk,
    int? baseSpDef,
    int? baseSpeed,
    String? learnsetJson,
    int? cachedAt,
  }) => PokemonCacheRow(
    dexNumber: dexNumber ?? this.dexNumber,
    name: name ?? this.name,
    baseHp: baseHp ?? this.baseHp,
    baseAttack: baseAttack ?? this.baseAttack,
    baseDefense: baseDefense ?? this.baseDefense,
    baseSpAtk: baseSpAtk ?? this.baseSpAtk,
    baseSpDef: baseSpDef ?? this.baseSpDef,
    baseSpeed: baseSpeed ?? this.baseSpeed,
    learnsetJson: learnsetJson ?? this.learnsetJson,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  PokemonCacheRow copyWithCompanion(PokemonCacheTableCompanion data) {
    return PokemonCacheRow(
      dexNumber: data.dexNumber.present ? data.dexNumber.value : this.dexNumber,
      name: data.name.present ? data.name.value : this.name,
      baseHp: data.baseHp.present ? data.baseHp.value : this.baseHp,
      baseAttack:
          data.baseAttack.present ? data.baseAttack.value : this.baseAttack,
      baseDefense:
          data.baseDefense.present ? data.baseDefense.value : this.baseDefense,
      baseSpAtk: data.baseSpAtk.present ? data.baseSpAtk.value : this.baseSpAtk,
      baseSpDef: data.baseSpDef.present ? data.baseSpDef.value : this.baseSpDef,
      baseSpeed: data.baseSpeed.present ? data.baseSpeed.value : this.baseSpeed,
      learnsetJson:
          data.learnsetJson.present
              ? data.learnsetJson.value
              : this.learnsetJson,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonCacheRow(')
          ..write('dexNumber: $dexNumber, ')
          ..write('name: $name, ')
          ..write('baseHp: $baseHp, ')
          ..write('baseAttack: $baseAttack, ')
          ..write('baseDefense: $baseDefense, ')
          ..write('baseSpAtk: $baseSpAtk, ')
          ..write('baseSpDef: $baseSpDef, ')
          ..write('baseSpeed: $baseSpeed, ')
          ..write('learnsetJson: $learnsetJson, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dexNumber,
    name,
    baseHp,
    baseAttack,
    baseDefense,
    baseSpAtk,
    baseSpDef,
    baseSpeed,
    learnsetJson,
    cachedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonCacheRow &&
          other.dexNumber == this.dexNumber &&
          other.name == this.name &&
          other.baseHp == this.baseHp &&
          other.baseAttack == this.baseAttack &&
          other.baseDefense == this.baseDefense &&
          other.baseSpAtk == this.baseSpAtk &&
          other.baseSpDef == this.baseSpDef &&
          other.baseSpeed == this.baseSpeed &&
          other.learnsetJson == this.learnsetJson &&
          other.cachedAt == this.cachedAt);
}

class PokemonCacheTableCompanion extends UpdateCompanion<PokemonCacheRow> {
  final Value<int> dexNumber;
  final Value<String> name;
  final Value<int> baseHp;
  final Value<int> baseAttack;
  final Value<int> baseDefense;
  final Value<int> baseSpAtk;
  final Value<int> baseSpDef;
  final Value<int> baseSpeed;
  final Value<String> learnsetJson;
  final Value<int> cachedAt;
  const PokemonCacheTableCompanion({
    this.dexNumber = const Value.absent(),
    this.name = const Value.absent(),
    this.baseHp = const Value.absent(),
    this.baseAttack = const Value.absent(),
    this.baseDefense = const Value.absent(),
    this.baseSpAtk = const Value.absent(),
    this.baseSpDef = const Value.absent(),
    this.baseSpeed = const Value.absent(),
    this.learnsetJson = const Value.absent(),
    this.cachedAt = const Value.absent(),
  });
  PokemonCacheTableCompanion.insert({
    this.dexNumber = const Value.absent(),
    required String name,
    required int baseHp,
    required int baseAttack,
    required int baseDefense,
    required int baseSpAtk,
    required int baseSpDef,
    required int baseSpeed,
    required String learnsetJson,
    required int cachedAt,
  }) : name = Value(name),
       baseHp = Value(baseHp),
       baseAttack = Value(baseAttack),
       baseDefense = Value(baseDefense),
       baseSpAtk = Value(baseSpAtk),
       baseSpDef = Value(baseSpDef),
       baseSpeed = Value(baseSpeed),
       learnsetJson = Value(learnsetJson),
       cachedAt = Value(cachedAt);
  static Insertable<PokemonCacheRow> custom({
    Expression<int>? dexNumber,
    Expression<String>? name,
    Expression<int>? baseHp,
    Expression<int>? baseAttack,
    Expression<int>? baseDefense,
    Expression<int>? baseSpAtk,
    Expression<int>? baseSpDef,
    Expression<int>? baseSpeed,
    Expression<String>? learnsetJson,
    Expression<int>? cachedAt,
  }) {
    return RawValuesInsertable({
      if (dexNumber != null) 'dex_number': dexNumber,
      if (name != null) 'name': name,
      if (baseHp != null) 'base_hp': baseHp,
      if (baseAttack != null) 'base_attack': baseAttack,
      if (baseDefense != null) 'base_defense': baseDefense,
      if (baseSpAtk != null) 'base_sp_atk': baseSpAtk,
      if (baseSpDef != null) 'base_sp_def': baseSpDef,
      if (baseSpeed != null) 'base_speed': baseSpeed,
      if (learnsetJson != null) 'learnset_json': learnsetJson,
      if (cachedAt != null) 'cached_at': cachedAt,
    });
  }

  PokemonCacheTableCompanion copyWith({
    Value<int>? dexNumber,
    Value<String>? name,
    Value<int>? baseHp,
    Value<int>? baseAttack,
    Value<int>? baseDefense,
    Value<int>? baseSpAtk,
    Value<int>? baseSpDef,
    Value<int>? baseSpeed,
    Value<String>? learnsetJson,
    Value<int>? cachedAt,
  }) {
    return PokemonCacheTableCompanion(
      dexNumber: dexNumber ?? this.dexNumber,
      name: name ?? this.name,
      baseHp: baseHp ?? this.baseHp,
      baseAttack: baseAttack ?? this.baseAttack,
      baseDefense: baseDefense ?? this.baseDefense,
      baseSpAtk: baseSpAtk ?? this.baseSpAtk,
      baseSpDef: baseSpDef ?? this.baseSpDef,
      baseSpeed: baseSpeed ?? this.baseSpeed,
      learnsetJson: learnsetJson ?? this.learnsetJson,
      cachedAt: cachedAt ?? this.cachedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dexNumber.present) {
      map['dex_number'] = Variable<int>(dexNumber.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (baseHp.present) {
      map['base_hp'] = Variable<int>(baseHp.value);
    }
    if (baseAttack.present) {
      map['base_attack'] = Variable<int>(baseAttack.value);
    }
    if (baseDefense.present) {
      map['base_defense'] = Variable<int>(baseDefense.value);
    }
    if (baseSpAtk.present) {
      map['base_sp_atk'] = Variable<int>(baseSpAtk.value);
    }
    if (baseSpDef.present) {
      map['base_sp_def'] = Variable<int>(baseSpDef.value);
    }
    if (baseSpeed.present) {
      map['base_speed'] = Variable<int>(baseSpeed.value);
    }
    if (learnsetJson.present) {
      map['learnset_json'] = Variable<String>(learnsetJson.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<int>(cachedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonCacheTableCompanion(')
          ..write('dexNumber: $dexNumber, ')
          ..write('name: $name, ')
          ..write('baseHp: $baseHp, ')
          ..write('baseAttack: $baseAttack, ')
          ..write('baseDefense: $baseDefense, ')
          ..write('baseSpAtk: $baseSpAtk, ')
          ..write('baseSpDef: $baseSpDef, ')
          ..write('baseSpeed: $baseSpeed, ')
          ..write('learnsetJson: $learnsetJson, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TeamsTableTable teamsTable = $TeamsTableTable(this);
  late final $TeamMembersTableTable teamMembersTable = $TeamMembersTableTable(
    this,
  );
  late final $MemberMovesTableTable memberMovesTable = $MemberMovesTableTable(
    this,
  );
  late final $PokemonCacheTableTable pokemonCacheTable =
      $PokemonCacheTableTable(this);
  late final TeamDao teamDao = TeamDao(this as AppDatabase);
  late final PokemonCacheDao pokemonCacheDao = PokemonCacheDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    teamsTable,
    teamMembersTable,
    memberMovesTable,
    pokemonCacheTable,
  ];
}

typedef $$TeamsTableTableCreateCompanionBuilder =
    TeamsTableCompanion Function({
      required String id,
      required String name,
      Value<String> syncStatus,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$TeamsTableTableUpdateCompanionBuilder =
    TeamsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> syncStatus,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$TeamsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TeamsTableTable> {
  $$TeamsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TeamsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamsTableTable> {
  $$TeamsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TeamsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamsTableTable> {
  $$TeamsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TeamsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TeamsTableTable,
          TeamRow,
          $$TeamsTableTableFilterComposer,
          $$TeamsTableTableOrderingComposer,
          $$TeamsTableTableAnnotationComposer,
          $$TeamsTableTableCreateCompanionBuilder,
          $$TeamsTableTableUpdateCompanionBuilder,
          (TeamRow, BaseReferences<_$AppDatabase, $TeamsTableTable, TeamRow>),
          TeamRow,
          PrefetchHooks Function()
        > {
  $$TeamsTableTableTableManager(_$AppDatabase db, $TeamsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TeamsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TeamsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$TeamsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TeamsTableCompanion(
                id: id,
                name: name,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> syncStatus = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TeamsTableCompanion.insert(
                id: id,
                name: name,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TeamsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TeamsTableTable,
      TeamRow,
      $$TeamsTableTableFilterComposer,
      $$TeamsTableTableOrderingComposer,
      $$TeamsTableTableAnnotationComposer,
      $$TeamsTableTableCreateCompanionBuilder,
      $$TeamsTableTableUpdateCompanionBuilder,
      (TeamRow, BaseReferences<_$AppDatabase, $TeamsTableTable, TeamRow>),
      TeamRow,
      PrefetchHooks Function()
    >;
typedef $$TeamMembersTableTableCreateCompanionBuilder =
    TeamMembersTableCompanion Function({
      required String id,
      required String teamId,
      required int speciesDex,
      required String nature,
      Value<int> spHp,
      Value<int> spAttack,
      Value<int> spDefense,
      Value<int> spSpAtk,
      Value<int> spSpDef,
      Value<int> spSpeed,
      Value<String?> heldItemId,
      Value<String?> heldItemName,
      Value<String?> heldItemDescription,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TeamMembersTableTableUpdateCompanionBuilder =
    TeamMembersTableCompanion Function({
      Value<String> id,
      Value<String> teamId,
      Value<int> speciesDex,
      Value<String> nature,
      Value<int> spHp,
      Value<int> spAttack,
      Value<int> spDefense,
      Value<int> spSpAtk,
      Value<int> spSpDef,
      Value<int> spSpeed,
      Value<String?> heldItemId,
      Value<String?> heldItemName,
      Value<String?> heldItemDescription,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$TeamMembersTableTableFilterComposer
    extends Composer<_$AppDatabase, $TeamMembersTableTable> {
  $$TeamMembersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get teamId => $composableBuilder(
    column: $table.teamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get speciesDex => $composableBuilder(
    column: $table.speciesDex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nature => $composableBuilder(
    column: $table.nature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spHp => $composableBuilder(
    column: $table.spHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spAttack => $composableBuilder(
    column: $table.spAttack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spDefense => $composableBuilder(
    column: $table.spDefense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spSpAtk => $composableBuilder(
    column: $table.spSpAtk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spSpDef => $composableBuilder(
    column: $table.spSpDef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spSpeed => $composableBuilder(
    column: $table.spSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heldItemId => $composableBuilder(
    column: $table.heldItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heldItemName => $composableBuilder(
    column: $table.heldItemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heldItemDescription => $composableBuilder(
    column: $table.heldItemDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TeamMembersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamMembersTableTable> {
  $$TeamMembersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get teamId => $composableBuilder(
    column: $table.teamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get speciesDex => $composableBuilder(
    column: $table.speciesDex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nature => $composableBuilder(
    column: $table.nature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spHp => $composableBuilder(
    column: $table.spHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spAttack => $composableBuilder(
    column: $table.spAttack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spDefense => $composableBuilder(
    column: $table.spDefense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spSpAtk => $composableBuilder(
    column: $table.spSpAtk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spSpDef => $composableBuilder(
    column: $table.spSpDef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spSpeed => $composableBuilder(
    column: $table.spSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heldItemId => $composableBuilder(
    column: $table.heldItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heldItemName => $composableBuilder(
    column: $table.heldItemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heldItemDescription => $composableBuilder(
    column: $table.heldItemDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TeamMembersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamMembersTableTable> {
  $$TeamMembersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get teamId =>
      $composableBuilder(column: $table.teamId, builder: (column) => column);

  GeneratedColumn<int> get speciesDex => $composableBuilder(
    column: $table.speciesDex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nature =>
      $composableBuilder(column: $table.nature, builder: (column) => column);

  GeneratedColumn<int> get spHp =>
      $composableBuilder(column: $table.spHp, builder: (column) => column);

  GeneratedColumn<int> get spAttack =>
      $composableBuilder(column: $table.spAttack, builder: (column) => column);

  GeneratedColumn<int> get spDefense =>
      $composableBuilder(column: $table.spDefense, builder: (column) => column);

  GeneratedColumn<int> get spSpAtk =>
      $composableBuilder(column: $table.spSpAtk, builder: (column) => column);

  GeneratedColumn<int> get spSpDef =>
      $composableBuilder(column: $table.spSpDef, builder: (column) => column);

  GeneratedColumn<int> get spSpeed =>
      $composableBuilder(column: $table.spSpeed, builder: (column) => column);

  GeneratedColumn<String> get heldItemId => $composableBuilder(
    column: $table.heldItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heldItemName => $composableBuilder(
    column: $table.heldItemName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heldItemDescription => $composableBuilder(
    column: $table.heldItemDescription,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$TeamMembersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TeamMembersTableTable,
          TeamMemberRow,
          $$TeamMembersTableTableFilterComposer,
          $$TeamMembersTableTableOrderingComposer,
          $$TeamMembersTableTableAnnotationComposer,
          $$TeamMembersTableTableCreateCompanionBuilder,
          $$TeamMembersTableTableUpdateCompanionBuilder,
          (
            TeamMemberRow,
            BaseReferences<
              _$AppDatabase,
              $TeamMembersTableTable,
              TeamMemberRow
            >,
          ),
          TeamMemberRow,
          PrefetchHooks Function()
        > {
  $$TeamMembersTableTableTableManager(
    _$AppDatabase db,
    $TeamMembersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$TeamMembersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TeamMembersTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$TeamMembersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> teamId = const Value.absent(),
                Value<int> speciesDex = const Value.absent(),
                Value<String> nature = const Value.absent(),
                Value<int> spHp = const Value.absent(),
                Value<int> spAttack = const Value.absent(),
                Value<int> spDefense = const Value.absent(),
                Value<int> spSpAtk = const Value.absent(),
                Value<int> spSpDef = const Value.absent(),
                Value<int> spSpeed = const Value.absent(),
                Value<String?> heldItemId = const Value.absent(),
                Value<String?> heldItemName = const Value.absent(),
                Value<String?> heldItemDescription = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TeamMembersTableCompanion(
                id: id,
                teamId: teamId,
                speciesDex: speciesDex,
                nature: nature,
                spHp: spHp,
                spAttack: spAttack,
                spDefense: spDefense,
                spSpAtk: spSpAtk,
                spSpDef: spSpDef,
                spSpeed: spSpeed,
                heldItemId: heldItemId,
                heldItemName: heldItemName,
                heldItemDescription: heldItemDescription,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String teamId,
                required int speciesDex,
                required String nature,
                Value<int> spHp = const Value.absent(),
                Value<int> spAttack = const Value.absent(),
                Value<int> spDefense = const Value.absent(),
                Value<int> spSpAtk = const Value.absent(),
                Value<int> spSpDef = const Value.absent(),
                Value<int> spSpeed = const Value.absent(),
                Value<String?> heldItemId = const Value.absent(),
                Value<String?> heldItemName = const Value.absent(),
                Value<String?> heldItemDescription = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TeamMembersTableCompanion.insert(
                id: id,
                teamId: teamId,
                speciesDex: speciesDex,
                nature: nature,
                spHp: spHp,
                spAttack: spAttack,
                spDefense: spDefense,
                spSpAtk: spSpAtk,
                spSpDef: spSpDef,
                spSpeed: spSpeed,
                heldItemId: heldItemId,
                heldItemName: heldItemName,
                heldItemDescription: heldItemDescription,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TeamMembersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TeamMembersTableTable,
      TeamMemberRow,
      $$TeamMembersTableTableFilterComposer,
      $$TeamMembersTableTableOrderingComposer,
      $$TeamMembersTableTableAnnotationComposer,
      $$TeamMembersTableTableCreateCompanionBuilder,
      $$TeamMembersTableTableUpdateCompanionBuilder,
      (
        TeamMemberRow,
        BaseReferences<_$AppDatabase, $TeamMembersTableTable, TeamMemberRow>,
      ),
      TeamMemberRow,
      PrefetchHooks Function()
    >;
typedef $$MemberMovesTableTableCreateCompanionBuilder =
    MemberMovesTableCompanion Function({
      required String id,
      required String memberId,
      required String moveId,
      required String displayName,
      required String type,
      required String category,
      required int pp,
      Value<int> power,
      Value<int> accuracy,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$MemberMovesTableTableUpdateCompanionBuilder =
    MemberMovesTableCompanion Function({
      Value<String> id,
      Value<String> memberId,
      Value<String> moveId,
      Value<String> displayName,
      Value<String> type,
      Value<String> category,
      Value<int> pp,
      Value<int> power,
      Value<int> accuracy,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$MemberMovesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MemberMovesTableTable> {
  $$MemberMovesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pp => $composableBuilder(
    column: $table.pp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MemberMovesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MemberMovesTableTable> {
  $$MemberMovesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moveId => $composableBuilder(
    column: $table.moveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pp => $composableBuilder(
    column: $table.pp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MemberMovesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MemberMovesTableTable> {
  $$MemberMovesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get moveId =>
      $composableBuilder(column: $table.moveId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get pp =>
      $composableBuilder(column: $table.pp, builder: (column) => column);

  GeneratedColumn<int> get power =>
      $composableBuilder(column: $table.power, builder: (column) => column);

  GeneratedColumn<int> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$MemberMovesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MemberMovesTableTable,
          MemberMoveRow,
          $$MemberMovesTableTableFilterComposer,
          $$MemberMovesTableTableOrderingComposer,
          $$MemberMovesTableTableAnnotationComposer,
          $$MemberMovesTableTableCreateCompanionBuilder,
          $$MemberMovesTableTableUpdateCompanionBuilder,
          (
            MemberMoveRow,
            BaseReferences<
              _$AppDatabase,
              $MemberMovesTableTable,
              MemberMoveRow
            >,
          ),
          MemberMoveRow,
          PrefetchHooks Function()
        > {
  $$MemberMovesTableTableTableManager(
    _$AppDatabase db,
    $MemberMovesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$MemberMovesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$MemberMovesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$MemberMovesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> moveId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> pp = const Value.absent(),
                Value<int> power = const Value.absent(),
                Value<int> accuracy = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemberMovesTableCompanion(
                id: id,
                memberId: memberId,
                moveId: moveId,
                displayName: displayName,
                type: type,
                category: category,
                pp: pp,
                power: power,
                accuracy: accuracy,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String memberId,
                required String moveId,
                required String displayName,
                required String type,
                required String category,
                required int pp,
                Value<int> power = const Value.absent(),
                Value<int> accuracy = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => MemberMovesTableCompanion.insert(
                id: id,
                memberId: memberId,
                moveId: moveId,
                displayName: displayName,
                type: type,
                category: category,
                pp: pp,
                power: power,
                accuracy: accuracy,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MemberMovesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MemberMovesTableTable,
      MemberMoveRow,
      $$MemberMovesTableTableFilterComposer,
      $$MemberMovesTableTableOrderingComposer,
      $$MemberMovesTableTableAnnotationComposer,
      $$MemberMovesTableTableCreateCompanionBuilder,
      $$MemberMovesTableTableUpdateCompanionBuilder,
      (
        MemberMoveRow,
        BaseReferences<_$AppDatabase, $MemberMovesTableTable, MemberMoveRow>,
      ),
      MemberMoveRow,
      PrefetchHooks Function()
    >;
typedef $$PokemonCacheTableTableCreateCompanionBuilder =
    PokemonCacheTableCompanion Function({
      Value<int> dexNumber,
      required String name,
      required int baseHp,
      required int baseAttack,
      required int baseDefense,
      required int baseSpAtk,
      required int baseSpDef,
      required int baseSpeed,
      required String learnsetJson,
      required int cachedAt,
    });
typedef $$PokemonCacheTableTableUpdateCompanionBuilder =
    PokemonCacheTableCompanion Function({
      Value<int> dexNumber,
      Value<String> name,
      Value<int> baseHp,
      Value<int> baseAttack,
      Value<int> baseDefense,
      Value<int> baseSpAtk,
      Value<int> baseSpDef,
      Value<int> baseSpeed,
      Value<String> learnsetJson,
      Value<int> cachedAt,
    });

class $$PokemonCacheTableTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonCacheTableTable> {
  $$PokemonCacheTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dexNumber => $composableBuilder(
    column: $table.dexNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseHp => $composableBuilder(
    column: $table.baseHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseAttack => $composableBuilder(
    column: $table.baseAttack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseDefense => $composableBuilder(
    column: $table.baseDefense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseSpAtk => $composableBuilder(
    column: $table.baseSpAtk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseSpDef => $composableBuilder(
    column: $table.baseSpDef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseSpeed => $composableBuilder(
    column: $table.baseSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get learnsetJson => $composableBuilder(
    column: $table.learnsetJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PokemonCacheTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonCacheTableTable> {
  $$PokemonCacheTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dexNumber => $composableBuilder(
    column: $table.dexNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseHp => $composableBuilder(
    column: $table.baseHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseAttack => $composableBuilder(
    column: $table.baseAttack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseDefense => $composableBuilder(
    column: $table.baseDefense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseSpAtk => $composableBuilder(
    column: $table.baseSpAtk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseSpDef => $composableBuilder(
    column: $table.baseSpDef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseSpeed => $composableBuilder(
    column: $table.baseSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get learnsetJson => $composableBuilder(
    column: $table.learnsetJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PokemonCacheTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonCacheTableTable> {
  $$PokemonCacheTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dexNumber =>
      $composableBuilder(column: $table.dexNumber, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get baseHp =>
      $composableBuilder(column: $table.baseHp, builder: (column) => column);

  GeneratedColumn<int> get baseAttack => $composableBuilder(
    column: $table.baseAttack,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseDefense => $composableBuilder(
    column: $table.baseDefense,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseSpAtk =>
      $composableBuilder(column: $table.baseSpAtk, builder: (column) => column);

  GeneratedColumn<int> get baseSpDef =>
      $composableBuilder(column: $table.baseSpDef, builder: (column) => column);

  GeneratedColumn<int> get baseSpeed =>
      $composableBuilder(column: $table.baseSpeed, builder: (column) => column);

  GeneratedColumn<String> get learnsetJson => $composableBuilder(
    column: $table.learnsetJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$PokemonCacheTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PokemonCacheTableTable,
          PokemonCacheRow,
          $$PokemonCacheTableTableFilterComposer,
          $$PokemonCacheTableTableOrderingComposer,
          $$PokemonCacheTableTableAnnotationComposer,
          $$PokemonCacheTableTableCreateCompanionBuilder,
          $$PokemonCacheTableTableUpdateCompanionBuilder,
          (
            PokemonCacheRow,
            BaseReferences<
              _$AppDatabase,
              $PokemonCacheTableTable,
              PokemonCacheRow
            >,
          ),
          PokemonCacheRow,
          PrefetchHooks Function()
        > {
  $$PokemonCacheTableTableTableManager(
    _$AppDatabase db,
    $PokemonCacheTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PokemonCacheTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$PokemonCacheTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$PokemonCacheTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> dexNumber = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> baseHp = const Value.absent(),
                Value<int> baseAttack = const Value.absent(),
                Value<int> baseDefense = const Value.absent(),
                Value<int> baseSpAtk = const Value.absent(),
                Value<int> baseSpDef = const Value.absent(),
                Value<int> baseSpeed = const Value.absent(),
                Value<String> learnsetJson = const Value.absent(),
                Value<int> cachedAt = const Value.absent(),
              }) => PokemonCacheTableCompanion(
                dexNumber: dexNumber,
                name: name,
                baseHp: baseHp,
                baseAttack: baseAttack,
                baseDefense: baseDefense,
                baseSpAtk: baseSpAtk,
                baseSpDef: baseSpDef,
                baseSpeed: baseSpeed,
                learnsetJson: learnsetJson,
                cachedAt: cachedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> dexNumber = const Value.absent(),
                required String name,
                required int baseHp,
                required int baseAttack,
                required int baseDefense,
                required int baseSpAtk,
                required int baseSpDef,
                required int baseSpeed,
                required String learnsetJson,
                required int cachedAt,
              }) => PokemonCacheTableCompanion.insert(
                dexNumber: dexNumber,
                name: name,
                baseHp: baseHp,
                baseAttack: baseAttack,
                baseDefense: baseDefense,
                baseSpAtk: baseSpAtk,
                baseSpDef: baseSpDef,
                baseSpeed: baseSpeed,
                learnsetJson: learnsetJson,
                cachedAt: cachedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PokemonCacheTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PokemonCacheTableTable,
      PokemonCacheRow,
      $$PokemonCacheTableTableFilterComposer,
      $$PokemonCacheTableTableOrderingComposer,
      $$PokemonCacheTableTableAnnotationComposer,
      $$PokemonCacheTableTableCreateCompanionBuilder,
      $$PokemonCacheTableTableUpdateCompanionBuilder,
      (
        PokemonCacheRow,
        BaseReferences<_$AppDatabase, $PokemonCacheTableTable, PokemonCacheRow>,
      ),
      PokemonCacheRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TeamsTableTableTableManager get teamsTable =>
      $$TeamsTableTableTableManager(_db, _db.teamsTable);
  $$TeamMembersTableTableTableManager get teamMembersTable =>
      $$TeamMembersTableTableTableManager(_db, _db.teamMembersTable);
  $$MemberMovesTableTableTableManager get memberMovesTable =>
      $$MemberMovesTableTableTableManager(_db, _db.memberMovesTable);
  $$PokemonCacheTableTableTableManager get pokemonCacheTable =>
      $$PokemonCacheTableTableTableManager(_db, _db.pokemonCacheTable);
}
