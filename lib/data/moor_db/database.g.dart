// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_this
class Briefing extends DataClass implements Insertable<Briefing> {
  final int id;
  final String name;
  final int sortPosition;
  final bool starred;
  final DateTime created;
  Briefing(
      {@required this.id,
      @required this.name,
      @required this.sortPosition,
      @required this.starred,
      @required this.created});
  factory Briefing.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    final boolType = db.typeSystem.forDartType<bool>();
    final dateTimeType = db.typeSystem.forDartType<DateTime>();
    return Briefing(
      id: intType.mapFromDatabaseResponse(data['${effectivePrefix}id']),
      name: stringType.mapFromDatabaseResponse(data['${effectivePrefix}name']),
      sortPosition: intType
          .mapFromDatabaseResponse(data['${effectivePrefix}sort_position']),
      starred:
          boolType.mapFromDatabaseResponse(data['${effectivePrefix}starred']),
      created: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}created']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || sortPosition != null) {
      map['sort_position'] = Variable<int>(sortPosition);
    }
    if (!nullToAbsent || starred != null) {
      map['starred'] = Variable<bool>(starred);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    return map;
  }

  BriefingsCompanion toCompanion(bool nullToAbsent) {
    return BriefingsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      sortPosition: sortPosition == null && nullToAbsent
          ? const Value.absent()
          : Value(sortPosition),
      starred: starred == null && nullToAbsent
          ? const Value.absent()
          : Value(starred),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
    );
  }

  factory Briefing.fromJson(Map<String, dynamic> json,
      {ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return Briefing(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sortPosition: serializer.fromJson<int>(json['sortPosition']),
      starred: serializer.fromJson<bool>(json['starred']),
      created: serializer.fromJson<DateTime>(json['created']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'sortPosition': serializer.toJson<int>(sortPosition),
      'starred': serializer.toJson<bool>(starred),
      'created': serializer.toJson<DateTime>(created),
    };
  }

  Briefing copyWith(
          {int id,
          String name,
          int sortPosition,
          bool starred,
          DateTime created}) =>
      Briefing(
        id: id ?? this.id,
        name: name ?? this.name,
        sortPosition: sortPosition ?? this.sortPosition,
        starred: starred ?? this.starred,
        created: created ?? this.created,
      );
  @override
  String toString() {
    return (StringBuffer('Briefing(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortPosition: $sortPosition, ')
          ..write('starred: $starred, ')
          ..write('created: $created')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => $mrjf($mrjc(
      id.hashCode,
      $mrjc(
          name.hashCode,
          $mrjc(sortPosition.hashCode,
              $mrjc(starred.hashCode, created.hashCode)))));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is Briefing &&
          other.id == this.id &&
          other.name == this.name &&
          other.sortPosition == this.sortPosition &&
          other.starred == this.starred &&
          other.created == this.created);
}

class BriefingsCompanion extends UpdateCompanion<Briefing> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> sortPosition;
  final Value<bool> starred;
  final Value<DateTime> created;
  const BriefingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sortPosition = const Value.absent(),
    this.starred = const Value.absent(),
    this.created = const Value.absent(),
  });
  BriefingsCompanion.insert({
    this.id = const Value.absent(),
    @required String name,
    @required int sortPosition,
    this.starred = const Value.absent(),
    this.created = const Value.absent(),
  })  : name = Value(name),
        sortPosition = Value(sortPosition);
  static Insertable<Briefing> custom({
    Expression<int> id,
    Expression<String> name,
    Expression<int> sortPosition,
    Expression<bool> starred,
    Expression<DateTime> created,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sortPosition != null) 'sort_position': sortPosition,
      if (starred != null) 'starred': starred,
      if (created != null) 'created': created,
    });
  }

  BriefingsCompanion copyWith(
      {Value<int> id,
      Value<String> name,
      Value<int> sortPosition,
      Value<bool> starred,
      Value<DateTime> created}) {
    return BriefingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sortPosition: sortPosition ?? this.sortPosition,
      starred: starred ?? this.starred,
      created: created ?? this.created,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortPosition.present) {
      map['sort_position'] = Variable<int>(sortPosition.value);
    }
    if (starred.present) {
      map['starred'] = Variable<bool>(starred.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    return map;
  }
}

class $BriefingsTable extends Briefings
    with TableInfo<$BriefingsTable, Briefing> {
  final GeneratedDatabase _db;
  final String _alias;
  $BriefingsTable(this._db, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  GeneratedIntColumn _id;
  @override
  GeneratedIntColumn get id => _id ??= _constructId();
  GeneratedIntColumn _constructId() {
    return GeneratedIntColumn('id', $tableName, false,
        hasAutoIncrement: true, declaredAsPrimaryKey: true);
  }

  final VerificationMeta _nameMeta = const VerificationMeta('name');
  GeneratedTextColumn _name;
  @override
  GeneratedTextColumn get name => _name ??= _constructName();
  GeneratedTextColumn _constructName() {
    return GeneratedTextColumn(
      'name',
      $tableName,
      false,
    );
  }

  final VerificationMeta _sortPositionMeta =
      const VerificationMeta('sortPosition');
  GeneratedIntColumn _sortPosition;
  @override
  GeneratedIntColumn get sortPosition =>
      _sortPosition ??= _constructSortPosition();
  GeneratedIntColumn _constructSortPosition() {
    return GeneratedIntColumn(
      'sort_position',
      $tableName,
      false,
    );
  }

  final VerificationMeta _starredMeta = const VerificationMeta('starred');
  GeneratedBoolColumn _starred;
  @override
  GeneratedBoolColumn get starred => _starred ??= _constructStarred();
  GeneratedBoolColumn _constructStarred() {
    return GeneratedBoolColumn('starred', $tableName, false,
        defaultValue: const Constant(false));
  }

  final VerificationMeta _createdMeta = const VerificationMeta('created');
  GeneratedDateTimeColumn _created;
  @override
  GeneratedDateTimeColumn get created => _created ??= _constructCreated();
  GeneratedDateTimeColumn _constructCreated() {
    return GeneratedDateTimeColumn(
      'created',
      $tableName,
      false,
    )..clientDefault = () => DateTime.now();
  }

  @override
  List<GeneratedColumn> get $columns =>
      [id, name, sortPosition, starred, created];
  @override
  $BriefingsTable get asDslTable => this;
  @override
  String get $tableName => _alias ?? 'briefings';
  @override
  final String actualTableName = 'briefings';
  @override
  VerificationContext validateIntegrity(Insertable<Briefing> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id'], _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name'], _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_position')) {
      context.handle(
          _sortPositionMeta,
          sortPosition.isAcceptableOrUnknown(
              data['sort_position'], _sortPositionMeta));
    } else if (isInserting) {
      context.missing(_sortPositionMeta);
    }
    if (data.containsKey('starred')) {
      context.handle(_starredMeta,
          starred.isAcceptableOrUnknown(data['starred'], _starredMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created'], _createdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Briefing map(Map<String, dynamic> data, {String tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : null;
    return Briefing.fromData(data, _db, prefix: effectivePrefix);
  }

  @override
  $BriefingsTable createAlias(String alias) {
    return $BriefingsTable(_db, alias);
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  $BriefingsTable _briefings;
  $BriefingsTable get briefings => _briefings ??= $BriefingsTable(this);
  BriefingsDao _briefingsDao;
  BriefingsDao get briefingsDao =>
      _briefingsDao ??= BriefingsDao(this as Database);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [briefings];
}
