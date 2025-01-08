// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'highscore_database.dart';

// ignore_for_file: type=lint
class $HighScoresTable extends HighScores
    with TableInfo<$HighScoresTable, HighScore> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HighScoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
      'score', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _heartMeta = const VerificationMeta('heart');
  @override
  late final GeneratedColumn<int> heart = GeneratedColumn<int>(
      'heart', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, score, heart, difficulty];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'high_scores';
  @override
  VerificationContext validateIntegrity(Insertable<HighScore> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('score')) {
      context.handle(
          _scoreMeta, score.isAcceptableOrUnknown(data['score']!, _scoreMeta));
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('heart')) {
      context.handle(
          _heartMeta, heart.isAcceptableOrUnknown(data['heart']!, _heartMeta));
    } else if (isInserting) {
      context.missing(_heartMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HighScore map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HighScore(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      score: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}score'])!,
      heart: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}heart'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}difficulty'])!,
    );
  }

  @override
  $HighScoresTable createAlias(String alias) {
    return $HighScoresTable(attachedDatabase, alias);
  }
}

class HighScore extends DataClass implements Insertable<HighScore> {
  final int id;
  final int score;
  final int heart;
  final String difficulty;
  const HighScore(
      {required this.id,
      required this.score,
      required this.heart,
      required this.difficulty});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['score'] = Variable<int>(score);
    map['heart'] = Variable<int>(heart);
    map['difficulty'] = Variable<String>(difficulty);
    return map;
  }

  HighScoresCompanion toCompanion(bool nullToAbsent) {
    return HighScoresCompanion(
      id: Value(id),
      score: Value(score),
      heart: Value(heart),
      difficulty: Value(difficulty),
    );
  }

  factory HighScore.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HighScore(
      id: serializer.fromJson<int>(json['id']),
      score: serializer.fromJson<int>(json['score']),
      heart: serializer.fromJson<int>(json['heart']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'score': serializer.toJson<int>(score),
      'heart': serializer.toJson<int>(heart),
      'difficulty': serializer.toJson<String>(difficulty),
    };
  }

  HighScore copyWith({int? id, int? score, int? heart, String? difficulty}) =>
      HighScore(
        id: id ?? this.id,
        score: score ?? this.score,
        heart: heart ?? this.heart,
        difficulty: difficulty ?? this.difficulty,
      );
  HighScore copyWithCompanion(HighScoresCompanion data) {
    return HighScore(
      id: data.id.present ? data.id.value : this.id,
      score: data.score.present ? data.score.value : this.score,
      heart: data.heart.present ? data.heart.value : this.heart,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HighScore(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('heart: $heart, ')
          ..write('difficulty: $difficulty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, score, heart, difficulty);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HighScore &&
          other.id == this.id &&
          other.score == this.score &&
          other.heart == this.heart &&
          other.difficulty == this.difficulty);
}

class HighScoresCompanion extends UpdateCompanion<HighScore> {
  final Value<int> id;
  final Value<int> score;
  final Value<int> heart;
  final Value<String> difficulty;
  const HighScoresCompanion({
    this.id = const Value.absent(),
    this.score = const Value.absent(),
    this.heart = const Value.absent(),
    this.difficulty = const Value.absent(),
  });
  HighScoresCompanion.insert({
    this.id = const Value.absent(),
    required int score,
    required int heart,
    required String difficulty,
  })  : score = Value(score),
        heart = Value(heart),
        difficulty = Value(difficulty);
  static Insertable<HighScore> custom({
    Expression<int>? id,
    Expression<int>? score,
    Expression<int>? heart,
    Expression<String>? difficulty,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (score != null) 'score': score,
      if (heart != null) 'heart': heart,
      if (difficulty != null) 'difficulty': difficulty,
    });
  }

  HighScoresCompanion copyWith(
      {Value<int>? id,
      Value<int>? score,
      Value<int>? heart,
      Value<String>? difficulty}) {
    return HighScoresCompanion(
      id: id ?? this.id,
      score: score ?? this.score,
      heart: heart ?? this.heart,
      difficulty: difficulty ?? this.difficulty,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (heart.present) {
      map['heart'] = Variable<int>(heart.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HighScoresCompanion(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('heart: $heart, ')
          ..write('difficulty: $difficulty')
          ..write(')'))
        .toString();
  }
}

abstract class _$MixKataHighScoreDatabase extends GeneratedDatabase {
  _$MixKataHighScoreDatabase(QueryExecutor e) : super(e);
  $MixKataHighScoreDatabaseManager get managers =>
      $MixKataHighScoreDatabaseManager(this);
  late final $HighScoresTable highScores = $HighScoresTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [highScores];
}

typedef $$HighScoresTableCreateCompanionBuilder = HighScoresCompanion Function({
  Value<int> id,
  required int score,
  required int heart,
  required String difficulty,
});
typedef $$HighScoresTableUpdateCompanionBuilder = HighScoresCompanion Function({
  Value<int> id,
  Value<int> score,
  Value<int> heart,
  Value<String> difficulty,
});

class $$HighScoresTableFilterComposer
    extends Composer<_$MixKataHighScoreDatabase, $HighScoresTable> {
  $$HighScoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get heart => $composableBuilder(
      column: $table.heart, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));
}

class $$HighScoresTableOrderingComposer
    extends Composer<_$MixKataHighScoreDatabase, $HighScoresTable> {
  $$HighScoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get heart => $composableBuilder(
      column: $table.heart, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));
}

class $$HighScoresTableAnnotationComposer
    extends Composer<_$MixKataHighScoreDatabase, $HighScoresTable> {
  $$HighScoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get heart =>
      $composableBuilder(column: $table.heart, builder: (column) => column);

  GeneratedColumn<String> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);
}

class $$HighScoresTableTableManager extends RootTableManager<
    _$MixKataHighScoreDatabase,
    $HighScoresTable,
    HighScore,
    $$HighScoresTableFilterComposer,
    $$HighScoresTableOrderingComposer,
    $$HighScoresTableAnnotationComposer,
    $$HighScoresTableCreateCompanionBuilder,
    $$HighScoresTableUpdateCompanionBuilder,
    (
      HighScore,
      BaseReferences<_$MixKataHighScoreDatabase, $HighScoresTable, HighScore>
    ),
    HighScore,
    PrefetchHooks Function()> {
  $$HighScoresTableTableManager(
      _$MixKataHighScoreDatabase db, $HighScoresTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HighScoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HighScoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HighScoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> score = const Value.absent(),
            Value<int> heart = const Value.absent(),
            Value<String> difficulty = const Value.absent(),
          }) =>
              HighScoresCompanion(
            id: id,
            score: score,
            heart: heart,
            difficulty: difficulty,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int score,
            required int heart,
            required String difficulty,
          }) =>
              HighScoresCompanion.insert(
            id: id,
            score: score,
            heart: heart,
            difficulty: difficulty,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HighScoresTableProcessedTableManager = ProcessedTableManager<
    _$MixKataHighScoreDatabase,
    $HighScoresTable,
    HighScore,
    $$HighScoresTableFilterComposer,
    $$HighScoresTableOrderingComposer,
    $$HighScoresTableAnnotationComposer,
    $$HighScoresTableCreateCompanionBuilder,
    $$HighScoresTableUpdateCompanionBuilder,
    (
      HighScore,
      BaseReferences<_$MixKataHighScoreDatabase, $HighScoresTable, HighScore>
    ),
    HighScore,
    PrefetchHooks Function()>;

class $MixKataHighScoreDatabaseManager {
  final _$MixKataHighScoreDatabase _db;
  $MixKataHighScoreDatabaseManager(this._db);
  $$HighScoresTableTableManager get highScores =>
      $$HighScoresTableTableManager(_db, _db.highScores);
}
