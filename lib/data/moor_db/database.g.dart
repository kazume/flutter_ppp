// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_this
class Briefing extends DataClass implements Insertable<Briefing> {
  final int id;
  final String name;
  final DateTime created;
  final DateTime lastEdit;
  final int sortPosition;
  final bool starred;
  Briefing(
      {@required this.id,
      @required this.name,
      @required this.created,
      @required this.lastEdit,
      @required this.sortPosition,
      @required this.starred});
  factory Briefing.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    final dateTimeType = db.typeSystem.forDartType<DateTime>();
    final boolType = db.typeSystem.forDartType<bool>();
    return Briefing(
      id: intType.mapFromDatabaseResponse(data['${effectivePrefix}id']),
      name: stringType.mapFromDatabaseResponse(data['${effectivePrefix}name']),
      created: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}created']),
      lastEdit: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit']),
      sortPosition: intType
          .mapFromDatabaseResponse(data['${effectivePrefix}sort_position']),
      starred:
          boolType.mapFromDatabaseResponse(data['${effectivePrefix}starred']),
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
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || lastEdit != null) {
      map['last_edit'] = Variable<DateTime>(lastEdit);
    }
    if (!nullToAbsent || sortPosition != null) {
      map['sort_position'] = Variable<int>(sortPosition);
    }
    if (!nullToAbsent || starred != null) {
      map['starred'] = Variable<bool>(starred);
    }
    return map;
  }

  BriefingsCompanion toCompanion(bool nullToAbsent) {
    return BriefingsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      lastEdit: lastEdit == null && nullToAbsent
          ? const Value.absent()
          : Value(lastEdit),
      sortPosition: sortPosition == null && nullToAbsent
          ? const Value.absent()
          : Value(sortPosition),
      starred: starred == null && nullToAbsent
          ? const Value.absent()
          : Value(starred),
    );
  }

  factory Briefing.fromJson(Map<String, dynamic> json,
      {ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return Briefing(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      created: serializer.fromJson<DateTime>(json['created']),
      lastEdit: serializer.fromJson<DateTime>(json['lastEdit']),
      sortPosition: serializer.fromJson<int>(json['sortPosition']),
      starred: serializer.fromJson<bool>(json['starred']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'created': serializer.toJson<DateTime>(created),
      'lastEdit': serializer.toJson<DateTime>(lastEdit),
      'sortPosition': serializer.toJson<int>(sortPosition),
      'starred': serializer.toJson<bool>(starred),
    };
  }

  Briefing copyWith(
          {int id,
          String name,
          DateTime created,
          DateTime lastEdit,
          int sortPosition,
          bool starred}) =>
      Briefing(
        id: id ?? this.id,
        name: name ?? this.name,
        created: created ?? this.created,
        lastEdit: lastEdit ?? this.lastEdit,
        sortPosition: sortPosition ?? this.sortPosition,
        starred: starred ?? this.starred,
      );
  @override
  String toString() {
    return (StringBuffer('Briefing(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('created: $created, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('sortPosition: $sortPosition, ')
          ..write('starred: $starred')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => $mrjf($mrjc(
      id.hashCode,
      $mrjc(
          name.hashCode,
          $mrjc(
              created.hashCode,
              $mrjc(lastEdit.hashCode,
                  $mrjc(sortPosition.hashCode, starred.hashCode))))));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is Briefing &&
          other.id == this.id &&
          other.name == this.name &&
          other.created == this.created &&
          other.lastEdit == this.lastEdit &&
          other.sortPosition == this.sortPosition &&
          other.starred == this.starred);
}

class BriefingsCompanion extends UpdateCompanion<Briefing> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> created;
  final Value<DateTime> lastEdit;
  final Value<int> sortPosition;
  final Value<bool> starred;
  const BriefingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.created = const Value.absent(),
    this.lastEdit = const Value.absent(),
    this.sortPosition = const Value.absent(),
    this.starred = const Value.absent(),
  });
  BriefingsCompanion.insert({
    this.id = const Value.absent(),
    @required String name,
    this.created = const Value.absent(),
    this.lastEdit = const Value.absent(),
    @required int sortPosition,
    this.starred = const Value.absent(),
  })  : name = Value(name),
        sortPosition = Value(sortPosition);
  static Insertable<Briefing> custom({
    Expression<int> id,
    Expression<String> name,
    Expression<DateTime> created,
    Expression<DateTime> lastEdit,
    Expression<int> sortPosition,
    Expression<bool> starred,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (created != null) 'created': created,
      if (lastEdit != null) 'last_edit': lastEdit,
      if (sortPosition != null) 'sort_position': sortPosition,
      if (starred != null) 'starred': starred,
    });
  }

  BriefingsCompanion copyWith(
      {Value<int> id,
      Value<String> name,
      Value<DateTime> created,
      Value<DateTime> lastEdit,
      Value<int> sortPosition,
      Value<bool> starred}) {
    return BriefingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      created: created ?? this.created,
      lastEdit: lastEdit ?? this.lastEdit,
      sortPosition: sortPosition ?? this.sortPosition,
      starred: starred ?? this.starred,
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
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (lastEdit.present) {
      map['last_edit'] = Variable<DateTime>(lastEdit.value);
    }
    if (sortPosition.present) {
      map['sort_position'] = Variable<int>(sortPosition.value);
    }
    if (starred.present) {
      map['starred'] = Variable<bool>(starred.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BriefingsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('created: $created, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('sortPosition: $sortPosition, ')
          ..write('starred: $starred')
          ..write(')'))
        .toString();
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

  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  GeneratedDateTimeColumn _lastEdit;
  @override
  GeneratedDateTimeColumn get lastEdit => _lastEdit ??= _constructLastEdit();
  GeneratedDateTimeColumn _constructLastEdit() {
    return GeneratedDateTimeColumn(
      'last_edit',
      $tableName,
      false,
    )..clientDefault = () => DateTime.now();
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

  @override
  List<GeneratedColumn> get $columns =>
      [id, name, created, lastEdit, sortPosition, starred];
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
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created'], _createdMeta));
    }
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit'], _lastEditMeta));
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

class Slide extends DataClass implements Insertable<Slide> {
  final int id;
  final int briefing;
  final SlideType type;
  final String name;
  final String content;
  final SlideData data;
  final DateTime lastEdit;
  final int sortPosition;
  final bool deleted;
  Slide(
      {@required this.id,
      @required this.briefing,
      @required this.type,
      @required this.name,
      this.content,
      this.data,
      @required this.lastEdit,
      @required this.sortPosition,
      @required this.deleted});
  factory Slide.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    final dateTimeType = db.typeSystem.forDartType<DateTime>();
    final boolType = db.typeSystem.forDartType<bool>();
    return Slide(
      id: intType.mapFromDatabaseResponse(data['${effectivePrefix}id']),
      briefing:
          intType.mapFromDatabaseResponse(data['${effectivePrefix}briefing']),
      type: $SlidesTable.$converter0.mapToDart(
          intType.mapFromDatabaseResponse(data['${effectivePrefix}type'])),
      name: stringType.mapFromDatabaseResponse(data['${effectivePrefix}name']),
      content:
          stringType.mapFromDatabaseResponse(data['${effectivePrefix}content']),
      data: $SlidesTable.$converter1.mapToDart(
          stringType.mapFromDatabaseResponse(data['${effectivePrefix}data'])),
      lastEdit: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit']),
      sortPosition: intType
          .mapFromDatabaseResponse(data['${effectivePrefix}sort_position']),
      deleted:
          boolType.mapFromDatabaseResponse(data['${effectivePrefix}deleted']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    if (!nullToAbsent || briefing != null) {
      map['briefing'] = Variable<int>(briefing);
    }
    if (!nullToAbsent || type != null) {
      final converter = $SlidesTable.$converter0;
      map['type'] = Variable<int>(converter.mapToSql(type));
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || data != null) {
      final converter = $SlidesTable.$converter1;
      map['data'] = Variable<String>(converter.mapToSql(data));
    }
    if (!nullToAbsent || lastEdit != null) {
      map['last_edit'] = Variable<DateTime>(lastEdit);
    }
    if (!nullToAbsent || sortPosition != null) {
      map['sort_position'] = Variable<int>(sortPosition);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<bool>(deleted);
    }
    return map;
  }

  SlidesCompanion toCompanion(bool nullToAbsent) {
    return SlidesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      briefing: briefing == null && nullToAbsent
          ? const Value.absent()
          : Value(briefing),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      lastEdit: lastEdit == null && nullToAbsent
          ? const Value.absent()
          : Value(lastEdit),
      sortPosition: sortPosition == null && nullToAbsent
          ? const Value.absent()
          : Value(sortPosition),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Slide.fromJson(Map<String, dynamic> json,
      {ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return Slide(
      id: serializer.fromJson<int>(json['id']),
      briefing: serializer.fromJson<int>(json['briefing']),
      type: serializer.fromJson<SlideType>(json['type']),
      name: serializer.fromJson<String>(json['name']),
      content: serializer.fromJson<String>(json['content']),
      data: serializer.fromJson<SlideData>(json['data']),
      lastEdit: serializer.fromJson<DateTime>(json['lastEdit']),
      sortPosition: serializer.fromJson<int>(json['sortPosition']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'briefing': serializer.toJson<int>(briefing),
      'type': serializer.toJson<SlideType>(type),
      'name': serializer.toJson<String>(name),
      'content': serializer.toJson<String>(content),
      'data': serializer.toJson<SlideData>(data),
      'lastEdit': serializer.toJson<DateTime>(lastEdit),
      'sortPosition': serializer.toJson<int>(sortPosition),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  Slide copyWith(
          {int id,
          int briefing,
          SlideType type,
          String name,
          String content,
          SlideData data,
          DateTime lastEdit,
          int sortPosition,
          bool deleted}) =>
      Slide(
        id: id ?? this.id,
        briefing: briefing ?? this.briefing,
        type: type ?? this.type,
        name: name ?? this.name,
        content: content ?? this.content,
        data: data ?? this.data,
        lastEdit: lastEdit ?? this.lastEdit,
        sortPosition: sortPosition ?? this.sortPosition,
        deleted: deleted ?? this.deleted,
      );
  @override
  String toString() {
    return (StringBuffer('Slide(')
          ..write('id: $id, ')
          ..write('briefing: $briefing, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('content: $content, ')
          ..write('data: $data, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('sortPosition: $sortPosition, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => $mrjf($mrjc(
      id.hashCode,
      $mrjc(
          briefing.hashCode,
          $mrjc(
              type.hashCode,
              $mrjc(
                  name.hashCode,
                  $mrjc(
                      content.hashCode,
                      $mrjc(
                          data.hashCode,
                          $mrjc(
                              lastEdit.hashCode,
                              $mrjc(sortPosition.hashCode,
                                  deleted.hashCode)))))))));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is Slide &&
          other.id == this.id &&
          other.briefing == this.briefing &&
          other.type == this.type &&
          other.name == this.name &&
          other.content == this.content &&
          other.data == this.data &&
          other.lastEdit == this.lastEdit &&
          other.sortPosition == this.sortPosition &&
          other.deleted == this.deleted);
}

class SlidesCompanion extends UpdateCompanion<Slide> {
  final Value<int> id;
  final Value<int> briefing;
  final Value<SlideType> type;
  final Value<String> name;
  final Value<String> content;
  final Value<SlideData> data;
  final Value<DateTime> lastEdit;
  final Value<int> sortPosition;
  final Value<bool> deleted;
  const SlidesCompanion({
    this.id = const Value.absent(),
    this.briefing = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    this.sortPosition = const Value.absent(),
    this.deleted = const Value.absent(),
  });
  SlidesCompanion.insert({
    this.id = const Value.absent(),
    @required int briefing,
    @required SlideType type,
    @required String name,
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    @required int sortPosition,
    this.deleted = const Value.absent(),
  })  : briefing = Value(briefing),
        type = Value(type),
        name = Value(name),
        sortPosition = Value(sortPosition);
  static Insertable<Slide> custom({
    Expression<int> id,
    Expression<int> briefing,
    Expression<int> type,
    Expression<String> name,
    Expression<String> content,
    Expression<String> data,
    Expression<DateTime> lastEdit,
    Expression<int> sortPosition,
    Expression<bool> deleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (briefing != null) 'briefing': briefing,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (content != null) 'content': content,
      if (data != null) 'data': data,
      if (lastEdit != null) 'last_edit': lastEdit,
      if (sortPosition != null) 'sort_position': sortPosition,
      if (deleted != null) 'deleted': deleted,
    });
  }

  SlidesCompanion copyWith(
      {Value<int> id,
      Value<int> briefing,
      Value<SlideType> type,
      Value<String> name,
      Value<String> content,
      Value<SlideData> data,
      Value<DateTime> lastEdit,
      Value<int> sortPosition,
      Value<bool> deleted}) {
    return SlidesCompanion(
      id: id ?? this.id,
      briefing: briefing ?? this.briefing,
      type: type ?? this.type,
      name: name ?? this.name,
      content: content ?? this.content,
      data: data ?? this.data,
      lastEdit: lastEdit ?? this.lastEdit,
      sortPosition: sortPosition ?? this.sortPosition,
      deleted: deleted ?? this.deleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (briefing.present) {
      map['briefing'] = Variable<int>(briefing.value);
    }
    if (type.present) {
      final converter = $SlidesTable.$converter0;
      map['type'] = Variable<int>(converter.mapToSql(type.value));
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (data.present) {
      final converter = $SlidesTable.$converter1;
      map['data'] = Variable<String>(converter.mapToSql(data.value));
    }
    if (lastEdit.present) {
      map['last_edit'] = Variable<DateTime>(lastEdit.value);
    }
    if (sortPosition.present) {
      map['sort_position'] = Variable<int>(sortPosition.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SlidesCompanion(')
          ..write('id: $id, ')
          ..write('briefing: $briefing, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('content: $content, ')
          ..write('data: $data, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('sortPosition: $sortPosition, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }
}

class $SlidesTable extends Slides with TableInfo<$SlidesTable, Slide> {
  final GeneratedDatabase _db;
  final String _alias;
  $SlidesTable(this._db, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  GeneratedIntColumn _id;
  @override
  GeneratedIntColumn get id => _id ??= _constructId();
  GeneratedIntColumn _constructId() {
    return GeneratedIntColumn('id', $tableName, false,
        hasAutoIncrement: true, declaredAsPrimaryKey: true);
  }

  final VerificationMeta _briefingMeta = const VerificationMeta('briefing');
  GeneratedIntColumn _briefing;
  @override
  GeneratedIntColumn get briefing => _briefing ??= _constructBriefing();
  GeneratedIntColumn _constructBriefing() {
    return GeneratedIntColumn('briefing', $tableName, false,
        $customConstraints: 'REFERENCES briefings(id) ON DELETE CASCADE');
  }

  final VerificationMeta _typeMeta = const VerificationMeta('type');
  GeneratedIntColumn _type;
  @override
  GeneratedIntColumn get type => _type ??= _constructType();
  GeneratedIntColumn _constructType() {
    return GeneratedIntColumn(
      'type',
      $tableName,
      false,
    );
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

  final VerificationMeta _contentMeta = const VerificationMeta('content');
  GeneratedTextColumn _content;
  @override
  GeneratedTextColumn get content => _content ??= _constructContent();
  GeneratedTextColumn _constructContent() {
    return GeneratedTextColumn(
      'content',
      $tableName,
      true,
    );
  }

  final VerificationMeta _dataMeta = const VerificationMeta('data');
  GeneratedTextColumn _data;
  @override
  GeneratedTextColumn get data => _data ??= _constructData();
  GeneratedTextColumn _constructData() {
    return GeneratedTextColumn(
      'data',
      $tableName,
      true,
    );
  }

  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  GeneratedDateTimeColumn _lastEdit;
  @override
  GeneratedDateTimeColumn get lastEdit => _lastEdit ??= _constructLastEdit();
  GeneratedDateTimeColumn _constructLastEdit() {
    return GeneratedDateTimeColumn(
      'last_edit',
      $tableName,
      false,
    )..clientDefault = () => DateTime.now();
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

  final VerificationMeta _deletedMeta = const VerificationMeta('deleted');
  GeneratedBoolColumn _deleted;
  @override
  GeneratedBoolColumn get deleted => _deleted ??= _constructDeleted();
  GeneratedBoolColumn _constructDeleted() {
    return GeneratedBoolColumn('deleted', $tableName, false,
        defaultValue: const Constant(false));
  }

  @override
  List<GeneratedColumn> get $columns => [
        id,
        briefing,
        type,
        name,
        content,
        data,
        lastEdit,
        sortPosition,
        deleted
      ];
  @override
  $SlidesTable get asDslTable => this;
  @override
  String get $tableName => _alias ?? 'slides';
  @override
  final String actualTableName = 'slides';
  @override
  VerificationContext validateIntegrity(Insertable<Slide> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id'], _idMeta));
    }
    if (data.containsKey('briefing')) {
      context.handle(_briefingMeta,
          briefing.isAcceptableOrUnknown(data['briefing'], _briefingMeta));
    } else if (isInserting) {
      context.missing(_briefingMeta);
    }
    context.handle(_typeMeta, const VerificationResult.success());
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name'], _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content'], _contentMeta));
    }
    context.handle(_dataMeta, const VerificationResult.success());
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit'], _lastEditMeta));
    }
    if (data.containsKey('sort_position')) {
      context.handle(
          _sortPositionMeta,
          sortPosition.isAcceptableOrUnknown(
              data['sort_position'], _sortPositionMeta));
    } else if (isInserting) {
      context.missing(_sortPositionMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted'], _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Slide map(Map<String, dynamic> data, {String tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : null;
    return Slide.fromData(data, _db, prefix: effectivePrefix);
  }

  @override
  $SlidesTable createAlias(String alias) {
    return $SlidesTable(_db, alias);
  }

  static TypeConverter<SlideType, int> $converter0 =
      const EnumIndexConverter<SlideType>(SlideType.values);
  static TypeConverter<SlideData, String> $converter1 =
      const SlideDataConverter();
}

class SlideBackup extends DataClass implements Insertable<SlideBackup> {
  final int slideId;
  final String name;
  final String content;
  final SlideData data;
  final DateTime lastEdit;
  final DateTime briefingEdit;
  SlideBackup(
      {@required this.slideId,
      @required this.name,
      this.content,
      this.data,
      this.lastEdit,
      this.briefingEdit});
  factory SlideBackup.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    final dateTimeType = db.typeSystem.forDartType<DateTime>();
    return SlideBackup(
      slideId:
          intType.mapFromDatabaseResponse(data['${effectivePrefix}slide_id']),
      name: stringType.mapFromDatabaseResponse(data['${effectivePrefix}name']),
      content:
          stringType.mapFromDatabaseResponse(data['${effectivePrefix}content']),
      data: $SlideBackupsTable.$converter0.mapToDart(
          stringType.mapFromDatabaseResponse(data['${effectivePrefix}data'])),
      lastEdit: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit']),
      briefingEdit: dateTimeType
          .mapFromDatabaseResponse(data['${effectivePrefix}briefing_edit']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || slideId != null) {
      map['slide_id'] = Variable<int>(slideId);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || data != null) {
      final converter = $SlideBackupsTable.$converter0;
      map['data'] = Variable<String>(converter.mapToSql(data));
    }
    if (!nullToAbsent || lastEdit != null) {
      map['last_edit'] = Variable<DateTime>(lastEdit);
    }
    if (!nullToAbsent || briefingEdit != null) {
      map['briefing_edit'] = Variable<DateTime>(briefingEdit);
    }
    return map;
  }

  SlideBackupsCompanion toCompanion(bool nullToAbsent) {
    return SlideBackupsCompanion(
      slideId: slideId == null && nullToAbsent
          ? const Value.absent()
          : Value(slideId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      lastEdit: lastEdit == null && nullToAbsent
          ? const Value.absent()
          : Value(lastEdit),
      briefingEdit: briefingEdit == null && nullToAbsent
          ? const Value.absent()
          : Value(briefingEdit),
    );
  }

  factory SlideBackup.fromJson(Map<String, dynamic> json,
      {ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return SlideBackup(
      slideId: serializer.fromJson<int>(json['slideId']),
      name: serializer.fromJson<String>(json['name']),
      content: serializer.fromJson<String>(json['content']),
      data: serializer.fromJson<SlideData>(json['data']),
      lastEdit: serializer.fromJson<DateTime>(json['lastEdit']),
      briefingEdit: serializer.fromJson<DateTime>(json['briefingEdit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slideId': serializer.toJson<int>(slideId),
      'name': serializer.toJson<String>(name),
      'content': serializer.toJson<String>(content),
      'data': serializer.toJson<SlideData>(data),
      'lastEdit': serializer.toJson<DateTime>(lastEdit),
      'briefingEdit': serializer.toJson<DateTime>(briefingEdit),
    };
  }

  SlideBackup copyWith(
          {int slideId,
          String name,
          String content,
          SlideData data,
          DateTime lastEdit,
          DateTime briefingEdit}) =>
      SlideBackup(
        slideId: slideId ?? this.slideId,
        name: name ?? this.name,
        content: content ?? this.content,
        data: data ?? this.data,
        lastEdit: lastEdit ?? this.lastEdit,
        briefingEdit: briefingEdit ?? this.briefingEdit,
      );
  @override
  String toString() {
    return (StringBuffer('SlideBackup(')
          ..write('slideId: $slideId, ')
          ..write('name: $name, ')
          ..write('content: $content, ')
          ..write('data: $data, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('briefingEdit: $briefingEdit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => $mrjf($mrjc(
      slideId.hashCode,
      $mrjc(
          name.hashCode,
          $mrjc(
              content.hashCode,
              $mrjc(data.hashCode,
                  $mrjc(lastEdit.hashCode, briefingEdit.hashCode))))));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is SlideBackup &&
          other.slideId == this.slideId &&
          other.name == this.name &&
          other.content == this.content &&
          other.data == this.data &&
          other.lastEdit == this.lastEdit &&
          other.briefingEdit == this.briefingEdit);
}

class SlideBackupsCompanion extends UpdateCompanion<SlideBackup> {
  final Value<int> slideId;
  final Value<String> name;
  final Value<String> content;
  final Value<SlideData> data;
  final Value<DateTime> lastEdit;
  final Value<DateTime> briefingEdit;
  const SlideBackupsCompanion({
    this.slideId = const Value.absent(),
    this.name = const Value.absent(),
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    this.briefingEdit = const Value.absent(),
  });
  SlideBackupsCompanion.insert({
    this.slideId = const Value.absent(),
    @required String name,
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    this.briefingEdit = const Value.absent(),
  }) : name = Value(name);
  static Insertable<SlideBackup> custom({
    Expression<int> slideId,
    Expression<String> name,
    Expression<String> content,
    Expression<String> data,
    Expression<DateTime> lastEdit,
    Expression<DateTime> briefingEdit,
  }) {
    return RawValuesInsertable({
      if (slideId != null) 'slide_id': slideId,
      if (name != null) 'name': name,
      if (content != null) 'content': content,
      if (data != null) 'data': data,
      if (lastEdit != null) 'last_edit': lastEdit,
      if (briefingEdit != null) 'briefing_edit': briefingEdit,
    });
  }

  SlideBackupsCompanion copyWith(
      {Value<int> slideId,
      Value<String> name,
      Value<String> content,
      Value<SlideData> data,
      Value<DateTime> lastEdit,
      Value<DateTime> briefingEdit}) {
    return SlideBackupsCompanion(
      slideId: slideId ?? this.slideId,
      name: name ?? this.name,
      content: content ?? this.content,
      data: data ?? this.data,
      lastEdit: lastEdit ?? this.lastEdit,
      briefingEdit: briefingEdit ?? this.briefingEdit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slideId.present) {
      map['slide_id'] = Variable<int>(slideId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (data.present) {
      final converter = $SlideBackupsTable.$converter0;
      map['data'] = Variable<String>(converter.mapToSql(data.value));
    }
    if (lastEdit.present) {
      map['last_edit'] = Variable<DateTime>(lastEdit.value);
    }
    if (briefingEdit.present) {
      map['briefing_edit'] = Variable<DateTime>(briefingEdit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SlideBackupsCompanion(')
          ..write('slideId: $slideId, ')
          ..write('name: $name, ')
          ..write('content: $content, ')
          ..write('data: $data, ')
          ..write('lastEdit: $lastEdit, ')
          ..write('briefingEdit: $briefingEdit')
          ..write(')'))
        .toString();
  }
}

class $SlideBackupsTable extends SlideBackups
    with TableInfo<$SlideBackupsTable, SlideBackup> {
  final GeneratedDatabase _db;
  final String _alias;
  $SlideBackupsTable(this._db, [this._alias]);
  final VerificationMeta _slideIdMeta = const VerificationMeta('slideId');
  GeneratedIntColumn _slideId;
  @override
  GeneratedIntColumn get slideId => _slideId ??= _constructSlideId();
  GeneratedIntColumn _constructSlideId() {
    return GeneratedIntColumn('slide_id', $tableName, false,
        $customConstraints: 'REFERENCES slides(id) ON DELETE CASCADE');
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

  final VerificationMeta _contentMeta = const VerificationMeta('content');
  GeneratedTextColumn _content;
  @override
  GeneratedTextColumn get content => _content ??= _constructContent();
  GeneratedTextColumn _constructContent() {
    return GeneratedTextColumn(
      'content',
      $tableName,
      true,
    );
  }

  final VerificationMeta _dataMeta = const VerificationMeta('data');
  GeneratedTextColumn _data;
  @override
  GeneratedTextColumn get data => _data ??= _constructData();
  GeneratedTextColumn _constructData() {
    return GeneratedTextColumn(
      'data',
      $tableName,
      true,
    );
  }

  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  GeneratedDateTimeColumn _lastEdit;
  @override
  GeneratedDateTimeColumn get lastEdit => _lastEdit ??= _constructLastEdit();
  GeneratedDateTimeColumn _constructLastEdit() {
    return GeneratedDateTimeColumn(
      'last_edit',
      $tableName,
      true,
    );
  }

  final VerificationMeta _briefingEditMeta =
      const VerificationMeta('briefingEdit');
  GeneratedDateTimeColumn _briefingEdit;
  @override
  GeneratedDateTimeColumn get briefingEdit =>
      _briefingEdit ??= _constructBriefingEdit();
  GeneratedDateTimeColumn _constructBriefingEdit() {
    return GeneratedDateTimeColumn(
      'briefing_edit',
      $tableName,
      true,
    );
  }

  @override
  List<GeneratedColumn> get $columns =>
      [slideId, name, content, data, lastEdit, briefingEdit];
  @override
  $SlideBackupsTable get asDslTable => this;
  @override
  String get $tableName => _alias ?? 'slide_backups';
  @override
  final String actualTableName = 'slide_backups';
  @override
  VerificationContext validateIntegrity(Insertable<SlideBackup> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slide_id')) {
      context.handle(_slideIdMeta,
          slideId.isAcceptableOrUnknown(data['slide_id'], _slideIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name'], _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content'], _contentMeta));
    }
    context.handle(_dataMeta, const VerificationResult.success());
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit'], _lastEditMeta));
    }
    if (data.containsKey('briefing_edit')) {
      context.handle(
          _briefingEditMeta,
          briefingEdit.isAcceptableOrUnknown(
              data['briefing_edit'], _briefingEditMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slideId};
  @override
  SlideBackup map(Map<String, dynamic> data, {String tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : null;
    return SlideBackup.fromData(data, _db, prefix: effectivePrefix);
  }

  @override
  $SlideBackupsTable createAlias(String alias) {
    return $SlideBackupsTable(_db, alias);
  }

  static TypeConverter<SlideData, String> $converter0 =
      const SlideDataConverter();
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  $BriefingsTable _briefings;
  $BriefingsTable get briefings => _briefings ??= $BriefingsTable(this);
  $SlidesTable _slides;
  $SlidesTable get slides => _slides ??= $SlidesTable(this);
  $SlideBackupsTable _slideBackups;
  $SlideBackupsTable get slideBackups =>
      _slideBackups ??= $SlideBackupsTable(this);
  BriefingsDao _briefingsDao;
  BriefingsDao get briefingsDao =>
      _briefingsDao ??= BriefingsDao(this as Database);
  SlidesDao _slidesDao;
  SlidesDao get slidesDao => _slidesDao ??= SlidesDao(this as Database);
  Future<int> updateSlidePosition(
      int updateValue, int briefing, int lowerBound, int upperBound) {
    return customUpdate(
      'UPDATE slides\n    SET sort_position = sort_position + :updateValue\n    WHERE briefing = :briefing AND sort_position >= :lowerBound AND sort_position <= :upperBound',
      variables: [
        Variable.withInt(updateValue),
        Variable.withInt(briefing),
        Variable.withInt(lowerBound),
        Variable.withInt(upperBound)
      ],
      updates: {slides},
      updateKind: UpdateKind.update,
    );
  }

  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [briefings, slides, slideBackups];
}
