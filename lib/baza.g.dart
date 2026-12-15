// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baza.dart';

// ignore_for_file: type=lint
class $ZadatciTable extends Zadatci with TableInfo<$ZadatciTable, ZadatakRed> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ZadatciTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _naslovMeta = const VerificationMeta('naslov');
  @override
  late final GeneratedColumn<String> naslov = GeneratedColumn<String>(
    'naslov',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zavrsenMeta = const VerificationMeta(
    'zavrsen',
  );
  @override
  late final GeneratedColumn<bool> zavrsen = GeneratedColumn<bool>(
    'zavrsen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("zavrsen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rokMeta = const VerificationMeta('rok');
  @override
  late final GeneratedColumn<DateTime> rok = GeneratedColumn<DateTime>(
    'rok',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, naslov, zavrsen, rok];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'zadatci';
  @override
  VerificationContext validateIntegrity(
    Insertable<ZadatakRed> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('naslov')) {
      context.handle(
        _naslovMeta,
        naslov.isAcceptableOrUnknown(data['naslov']!, _naslovMeta),
      );
    } else if (isInserting) {
      context.missing(_naslovMeta);
    }
    if (data.containsKey('zavrsen')) {
      context.handle(
        _zavrsenMeta,
        zavrsen.isAcceptableOrUnknown(data['zavrsen']!, _zavrsenMeta),
      );
    }
    if (data.containsKey('rok')) {
      context.handle(
        _rokMeta,
        rok.isAcceptableOrUnknown(data['rok']!, _rokMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ZadatakRed map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ZadatakRed(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      naslov: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}naslov'],
      )!,
      zavrsen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}zavrsen'],
      )!,
      rok: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rok'],
      ),
    );
  }

  @override
  $ZadatciTable createAlias(String alias) {
    return $ZadatciTable(attachedDatabase, alias);
  }
}

class ZadatakRed extends DataClass implements Insertable<ZadatakRed> {
  final int id;
  final String naslov;
  final bool zavrsen;
  final DateTime? rok;
  const ZadatakRed({
    required this.id,
    required this.naslov,
    required this.zavrsen,
    this.rok,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['naslov'] = Variable<String>(naslov);
    map['zavrsen'] = Variable<bool>(zavrsen);
    if (!nullToAbsent || rok != null) {
      map['rok'] = Variable<DateTime>(rok);
    }
    return map;
  }

  ZadatciCompanion toCompanion(bool nullToAbsent) {
    return ZadatciCompanion(
      id: Value(id),
      naslov: Value(naslov),
      zavrsen: Value(zavrsen),
      rok: rok == null && nullToAbsent ? const Value.absent() : Value(rok),
    );
  }

  factory ZadatakRed.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ZadatakRed(
      id: serializer.fromJson<int>(json['id']),
      naslov: serializer.fromJson<String>(json['naslov']),
      zavrsen: serializer.fromJson<bool>(json['zavrsen']),
      rok: serializer.fromJson<DateTime?>(json['rok']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'naslov': serializer.toJson<String>(naslov),
      'zavrsen': serializer.toJson<bool>(zavrsen),
      'rok': serializer.toJson<DateTime?>(rok),
    };
  }

  ZadatakRed copyWith({
    int? id,
    String? naslov,
    bool? zavrsen,
    Value<DateTime?> rok = const Value.absent(),
  }) => ZadatakRed(
    id: id ?? this.id,
    naslov: naslov ?? this.naslov,
    zavrsen: zavrsen ?? this.zavrsen,
    rok: rok.present ? rok.value : this.rok,
  );
  ZadatakRed copyWithCompanion(ZadatciCompanion data) {
    return ZadatakRed(
      id: data.id.present ? data.id.value : this.id,
      naslov: data.naslov.present ? data.naslov.value : this.naslov,
      zavrsen: data.zavrsen.present ? data.zavrsen.value : this.zavrsen,
      rok: data.rok.present ? data.rok.value : this.rok,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ZadatakRed(')
          ..write('id: $id, ')
          ..write('naslov: $naslov, ')
          ..write('zavrsen: $zavrsen, ')
          ..write('rok: $rok')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, naslov, zavrsen, rok);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ZadatakRed &&
          other.id == this.id &&
          other.naslov == this.naslov &&
          other.zavrsen == this.zavrsen &&
          other.rok == this.rok);
}

class ZadatciCompanion extends UpdateCompanion<ZadatakRed> {
  final Value<int> id;
  final Value<String> naslov;
  final Value<bool> zavrsen;
  final Value<DateTime?> rok;
  const ZadatciCompanion({
    this.id = const Value.absent(),
    this.naslov = const Value.absent(),
    this.zavrsen = const Value.absent(),
    this.rok = const Value.absent(),
  });
  ZadatciCompanion.insert({
    this.id = const Value.absent(),
    required String naslov,
    this.zavrsen = const Value.absent(),
    this.rok = const Value.absent(),
  }) : naslov = Value(naslov);
  static Insertable<ZadatakRed> custom({
    Expression<int>? id,
    Expression<String>? naslov,
    Expression<bool>? zavrsen,
    Expression<DateTime>? rok,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (naslov != null) 'naslov': naslov,
      if (zavrsen != null) 'zavrsen': zavrsen,
      if (rok != null) 'rok': rok,
    });
  }

  ZadatciCompanion copyWith({
    Value<int>? id,
    Value<String>? naslov,
    Value<bool>? zavrsen,
    Value<DateTime?>? rok,
  }) {
    return ZadatciCompanion(
      id: id ?? this.id,
      naslov: naslov ?? this.naslov,
      zavrsen: zavrsen ?? this.zavrsen,
      rok: rok ?? this.rok,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (naslov.present) {
      map['naslov'] = Variable<String>(naslov.value);
    }
    if (zavrsen.present) {
      map['zavrsen'] = Variable<bool>(zavrsen.value);
    }
    if (rok.present) {
      map['rok'] = Variable<DateTime>(rok.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ZadatciCompanion(')
          ..write('id: $id, ')
          ..write('naslov: $naslov, ')
          ..write('zavrsen: $zavrsen, ')
          ..write('rok: $rok')
          ..write(')'))
        .toString();
  }
}

abstract class _$Baza extends GeneratedDatabase {
  _$Baza(QueryExecutor e) : super(e);
  $BazaManager get managers => $BazaManager(this);
  late final $ZadatciTable zadatci = $ZadatciTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [zadatci];
}

typedef $$ZadatciTableCreateCompanionBuilder =
    ZadatciCompanion Function({
      Value<int> id,
      required String naslov,
      Value<bool> zavrsen,
      Value<DateTime?> rok,
    });
typedef $$ZadatciTableUpdateCompanionBuilder =
    ZadatciCompanion Function({
      Value<int> id,
      Value<String> naslov,
      Value<bool> zavrsen,
      Value<DateTime?> rok,
    });

class $$ZadatciTableFilterComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get naslov => $composableBuilder(
    column: $table.naslov,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get zavrsen => $composableBuilder(
    column: $table.zavrsen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get rok => $composableBuilder(
    column: $table.rok,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ZadatciTableOrderingComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get naslov => $composableBuilder(
    column: $table.naslov,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get zavrsen => $composableBuilder(
    column: $table.zavrsen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get rok => $composableBuilder(
    column: $table.rok,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ZadatciTableAnnotationComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get naslov =>
      $composableBuilder(column: $table.naslov, builder: (column) => column);

  GeneratedColumn<bool> get zavrsen =>
      $composableBuilder(column: $table.zavrsen, builder: (column) => column);

  GeneratedColumn<DateTime> get rok =>
      $composableBuilder(column: $table.rok, builder: (column) => column);
}

class $$ZadatciTableTableManager
    extends
        RootTableManager<
          _$Baza,
          $ZadatciTable,
          ZadatakRed,
          $$ZadatciTableFilterComposer,
          $$ZadatciTableOrderingComposer,
          $$ZadatciTableAnnotationComposer,
          $$ZadatciTableCreateCompanionBuilder,
          $$ZadatciTableUpdateCompanionBuilder,
          (ZadatakRed, BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>),
          ZadatakRed,
          PrefetchHooks Function()
        > {
  $$ZadatciTableTableManager(_$Baza db, $ZadatciTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ZadatciTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ZadatciTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ZadatciTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> naslov = const Value.absent(),
                Value<bool> zavrsen = const Value.absent(),
                Value<DateTime?> rok = const Value.absent(),
              }) => ZadatciCompanion(
                id: id,
                naslov: naslov,
                zavrsen: zavrsen,
                rok: rok,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String naslov,
                Value<bool> zavrsen = const Value.absent(),
                Value<DateTime?> rok = const Value.absent(),
              }) => ZadatciCompanion.insert(
                id: id,
                naslov: naslov,
                zavrsen: zavrsen,
                rok: rok,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ZadatciTable, ZadatakRed>(table),
                  BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ZadatciTableProcessedTableManager =
    ProcessedTableManager<
      _$Baza,
      $ZadatciTable,
      ZadatakRed,
      $$ZadatciTableFilterComposer,
      $$ZadatciTableOrderingComposer,
      $$ZadatciTableAnnotationComposer,
      $$ZadatciTableCreateCompanionBuilder,
      $$ZadatciTableUpdateCompanionBuilder,
      (ZadatakRed, BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>),
      ZadatakRed,
      PrefetchHooks Function()
    >;

class $BazaManager {
  final _$Baza _db;
  $BazaManager(this._db);
  $$ZadatciTableTableManager get zadatci =>
      $$ZadatciTableTableManager(_db, _db.zadatci);
}
