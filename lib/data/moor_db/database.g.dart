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
      {required this.id,
      required this.name,
      required this.created,
      required this.lastEdit,
      required this.sortPosition,
      required this.starred});
  factory Briefing.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return Briefing(
      id: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      name: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}name'])!,
      created: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}created'])!,
      lastEdit: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit'])!,
      sortPosition: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sort_position'])!,
      starred: const BoolType()
          .mapFromDatabaseResponse(data['${effectivePrefix}starred'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created'] = Variable<DateTime>(created);
    map['last_edit'] = Variable<DateTime>(lastEdit);
    map['sort_position'] = Variable<int>(sortPosition);
    map['starred'] = Variable<bool>(starred);
    return map;
  }

  BriefingsCompanion toCompanion(bool nullToAbsent) {
    return BriefingsCompanion(
      id: Value(id),
      name: Value(name),
      created: Value(created),
      lastEdit: Value(lastEdit),
      sortPosition: Value(sortPosition),
      starred: Value(starred),
    );
  }

  factory Briefing.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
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
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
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
          {int? id,
          String? name,
          DateTime? created,
          DateTime? lastEdit,
          int? sortPosition,
          bool? starred}) =>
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
  bool operator ==(Object other) =>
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
    required String name,
    this.created = const Value.absent(),
    this.lastEdit = const Value.absent(),
    required int sortPosition,
    this.starred = const Value.absent(),
  })  : name = Value(name),
        sortPosition = Value(sortPosition);
  static Insertable<Briefing> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? created,
    Expression<DateTime>? lastEdit,
    Expression<int>? sortPosition,
    Expression<bool>? starred,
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
      {Value<int>? id,
      Value<String>? name,
      Value<DateTime>? created,
      Value<DateTime>? lastEdit,
      Value<int>? sortPosition,
      Value<bool>? starred}) {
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
  final String? _alias;
  $BriefingsTable(this._db, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int?> id = GeneratedColumn<int?>(
      'id', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      defaultConstraints: 'PRIMARY KEY AUTOINCREMENT');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String?> name = GeneratedColumn<String?>(
      'name', aliasedName, false,
      typeName: 'TEXT', requiredDuringInsert: true);
  final VerificationMeta _createdMeta = const VerificationMeta('created');
  late final GeneratedColumn<DateTime?> created = GeneratedColumn<DateTime?>(
      'created', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  late final GeneratedColumn<DateTime?> lastEdit = GeneratedColumn<DateTime?>(
      'last_edit', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  final VerificationMeta _sortPositionMeta =
      const VerificationMeta('sortPosition');
  late final GeneratedColumn<int?> sortPosition = GeneratedColumn<int?>(
      'sort_position', aliasedName, false,
      typeName: 'INTEGER', requiredDuringInsert: true);
  final VerificationMeta _starredMeta = const VerificationMeta('starred');
  late final GeneratedColumn<bool?> starred = GeneratedColumn<bool?>(
      'starred', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      defaultConstraints: 'CHECK (starred IN (0, 1))',
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, created, lastEdit, sortPosition, starred];
  @override
  String get aliasedName => _alias ?? 'briefings';
  @override
  String get actualTableName => 'briefings';
  @override
  VerificationContext validateIntegrity(Insertable<Briefing> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit']!, _lastEditMeta));
    }
    if (data.containsKey('sort_position')) {
      context.handle(
          _sortPositionMeta,
          sortPosition.isAcceptableOrUnknown(
              data['sort_position']!, _sortPositionMeta));
    } else if (isInserting) {
      context.missing(_sortPositionMeta);
    }
    if (data.containsKey('starred')) {
      context.handle(_starredMeta,
          starred.isAcceptableOrUnknown(data['starred']!, _starredMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Briefing map(Map<String, dynamic> data, {String? tablePrefix}) {
    return Briefing.fromData(data, _db,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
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
  final String? content;
  final SlideData? data;
  final DateTime lastEdit;
  final int sortPosition;
  final bool deleted;
  Slide(
      {required this.id,
      required this.briefing,
      required this.type,
      required this.name,
      this.content,
      this.data,
      required this.lastEdit,
      required this.sortPosition,
      required this.deleted});
  factory Slide.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return Slide(
      id: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      briefing: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}briefing'])!,
      type: $SlidesTable.$converter0.mapToDart(const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}type']))!,
      name: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}name'])!,
      content: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}content']),
      data: $SlidesTable.$converter1.mapToDart(const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}data'])),
      lastEdit: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit'])!,
      sortPosition: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sort_position'])!,
      deleted: const BoolType()
          .mapFromDatabaseResponse(data['${effectivePrefix}deleted'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['briefing'] = Variable<int>(briefing);
    {
      final converter = $SlidesTable.$converter0;
      map['type'] = Variable<int>(converter.mapToSql(type)!);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String?>(content);
    }
    if (!nullToAbsent || data != null) {
      final converter = $SlidesTable.$converter1;
      map['data'] = Variable<String?>(converter.mapToSql(data));
    }
    map['last_edit'] = Variable<DateTime>(lastEdit);
    map['sort_position'] = Variable<int>(sortPosition);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  SlidesCompanion toCompanion(bool nullToAbsent) {
    return SlidesCompanion(
      id: Value(id),
      briefing: Value(briefing),
      type: Value(type),
      name: Value(name),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      lastEdit: Value(lastEdit),
      sortPosition: Value(sortPosition),
      deleted: Value(deleted),
    );
  }

  factory Slide.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return Slide(
      id: serializer.fromJson<int>(json['id']),
      briefing: serializer.fromJson<int>(json['briefing']),
      type: serializer.fromJson<SlideType>(json['type']),
      name: serializer.fromJson<String>(json['name']),
      content: serializer.fromJson<String?>(json['content']),
      data: serializer.fromJson<SlideData?>(json['data']),
      lastEdit: serializer.fromJson<DateTime>(json['lastEdit']),
      sortPosition: serializer.fromJson<int>(json['sortPosition']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'briefing': serializer.toJson<int>(briefing),
      'type': serializer.toJson<SlideType>(type),
      'name': serializer.toJson<String>(name),
      'content': serializer.toJson<String?>(content),
      'data': serializer.toJson<SlideData?>(data),
      'lastEdit': serializer.toJson<DateTime>(lastEdit),
      'sortPosition': serializer.toJson<int>(sortPosition),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  Slide copyWith(
          {int? id,
          int? briefing,
          SlideType? type,
          String? name,
          String? content,
          SlideData? data,
          DateTime? lastEdit,
          int? sortPosition,
          bool? deleted}) =>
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
  bool operator ==(Object other) =>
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
  final Value<String?> content;
  final Value<SlideData?> data;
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
    required int briefing,
    required SlideType type,
    required String name,
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    required int sortPosition,
    this.deleted = const Value.absent(),
  })  : briefing = Value(briefing),
        type = Value(type),
        name = Value(name),
        sortPosition = Value(sortPosition);
  static Insertable<Slide> custom({
    Expression<int>? id,
    Expression<int>? briefing,
    Expression<SlideType>? type,
    Expression<String>? name,
    Expression<String?>? content,
    Expression<SlideData?>? data,
    Expression<DateTime>? lastEdit,
    Expression<int>? sortPosition,
    Expression<bool>? deleted,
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
      {Value<int>? id,
      Value<int>? briefing,
      Value<SlideType>? type,
      Value<String>? name,
      Value<String?>? content,
      Value<SlideData?>? data,
      Value<DateTime>? lastEdit,
      Value<int>? sortPosition,
      Value<bool>? deleted}) {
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
      map['type'] = Variable<int>(converter.mapToSql(type.value)!);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (content.present) {
      map['content'] = Variable<String?>(content.value);
    }
    if (data.present) {
      final converter = $SlidesTable.$converter1;
      map['data'] = Variable<String?>(converter.mapToSql(data.value));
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
  final String? _alias;
  $SlidesTable(this._db, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int?> id = GeneratedColumn<int?>(
      'id', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      defaultConstraints: 'PRIMARY KEY AUTOINCREMENT');
  final VerificationMeta _briefingMeta = const VerificationMeta('briefing');
  late final GeneratedColumn<int?> briefing = GeneratedColumn<int?>(
      'briefing', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES briefings(id) ON DELETE CASCADE');
  final VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumnWithTypeConverter<SlideType, int?> type =
      GeneratedColumn<int?>('type', aliasedName, false,
              typeName: 'INTEGER', requiredDuringInsert: true)
          .withConverter<SlideType>($SlidesTable.$converter0);
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String?> name = GeneratedColumn<String?>(
      'name', aliasedName, false,
      typeName: 'TEXT', requiredDuringInsert: true);
  final VerificationMeta _contentMeta = const VerificationMeta('content');
  late final GeneratedColumn<String?> content = GeneratedColumn<String?>(
      'content', aliasedName, true,
      typeName: 'TEXT', requiredDuringInsert: false);
  final VerificationMeta _dataMeta = const VerificationMeta('data');
  late final GeneratedColumnWithTypeConverter<SlideData, String?> data =
      GeneratedColumn<String?>('data', aliasedName, true,
              typeName: 'TEXT', requiredDuringInsert: false)
          .withConverter<SlideData>($SlidesTable.$converter1);
  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  late final GeneratedColumn<DateTime?> lastEdit = GeneratedColumn<DateTime?>(
      'last_edit', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  final VerificationMeta _sortPositionMeta =
      const VerificationMeta('sortPosition');
  late final GeneratedColumn<int?> sortPosition = GeneratedColumn<int?>(
      'sort_position', aliasedName, false,
      typeName: 'INTEGER', requiredDuringInsert: true);
  final VerificationMeta _deletedMeta = const VerificationMeta('deleted');
  late final GeneratedColumn<bool?> deleted = GeneratedColumn<bool?>(
      'deleted', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      defaultConstraints: 'CHECK (deleted IN (0, 1))',
      defaultValue: const Constant(false));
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
  String get aliasedName => _alias ?? 'slides';
  @override
  String get actualTableName => 'slides';
  @override
  VerificationContext validateIntegrity(Insertable<Slide> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('briefing')) {
      context.handle(_briefingMeta,
          briefing.isAcceptableOrUnknown(data['briefing']!, _briefingMeta));
    } else if (isInserting) {
      context.missing(_briefingMeta);
    }
    context.handle(_typeMeta, const VerificationResult.success());
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    context.handle(_dataMeta, const VerificationResult.success());
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit']!, _lastEditMeta));
    }
    if (data.containsKey('sort_position')) {
      context.handle(
          _sortPositionMeta,
          sortPosition.isAcceptableOrUnknown(
              data['sort_position']!, _sortPositionMeta));
    } else if (isInserting) {
      context.missing(_sortPositionMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Slide map(Map<String, dynamic> data, {String? tablePrefix}) {
    return Slide.fromData(data, _db,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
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
  final String? content;
  final SlideData? data;
  final DateTime? lastEdit;
  final DateTime? briefingEdit;
  SlideBackup(
      {required this.slideId,
      required this.name,
      this.content,
      this.data,
      this.lastEdit,
      this.briefingEdit});
  factory SlideBackup.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return SlideBackup(
      slideId: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}slide_id'])!,
      name: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}name'])!,
      content: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}content']),
      data: $SlideBackupsTable.$converter0.mapToDart(const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}data'])),
      lastEdit: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}last_edit']),
      briefingEdit: const DateTimeType()
          .mapFromDatabaseResponse(data['${effectivePrefix}briefing_edit']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slide_id'] = Variable<int>(slideId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String?>(content);
    }
    if (!nullToAbsent || data != null) {
      final converter = $SlideBackupsTable.$converter0;
      map['data'] = Variable<String?>(converter.mapToSql(data));
    }
    if (!nullToAbsent || lastEdit != null) {
      map['last_edit'] = Variable<DateTime?>(lastEdit);
    }
    if (!nullToAbsent || briefingEdit != null) {
      map['briefing_edit'] = Variable<DateTime?>(briefingEdit);
    }
    return map;
  }

  SlideBackupsCompanion toCompanion(bool nullToAbsent) {
    return SlideBackupsCompanion(
      slideId: Value(slideId),
      name: Value(name),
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
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return SlideBackup(
      slideId: serializer.fromJson<int>(json['slideId']),
      name: serializer.fromJson<String>(json['name']),
      content: serializer.fromJson<String?>(json['content']),
      data: serializer.fromJson<SlideData?>(json['data']),
      lastEdit: serializer.fromJson<DateTime?>(json['lastEdit']),
      briefingEdit: serializer.fromJson<DateTime?>(json['briefingEdit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slideId': serializer.toJson<int>(slideId),
      'name': serializer.toJson<String>(name),
      'content': serializer.toJson<String?>(content),
      'data': serializer.toJson<SlideData?>(data),
      'lastEdit': serializer.toJson<DateTime?>(lastEdit),
      'briefingEdit': serializer.toJson<DateTime?>(briefingEdit),
    };
  }

  SlideBackup copyWith(
          {int? slideId,
          String? name,
          String? content,
          SlideData? data,
          DateTime? lastEdit,
          DateTime? briefingEdit}) =>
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
  bool operator ==(Object other) =>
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
  final Value<String?> content;
  final Value<SlideData?> data;
  final Value<DateTime?> lastEdit;
  final Value<DateTime?> briefingEdit;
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
    required String name,
    this.content = const Value.absent(),
    this.data = const Value.absent(),
    this.lastEdit = const Value.absent(),
    this.briefingEdit = const Value.absent(),
  }) : name = Value(name);
  static Insertable<SlideBackup> custom({
    Expression<int>? slideId,
    Expression<String>? name,
    Expression<String?>? content,
    Expression<SlideData?>? data,
    Expression<DateTime?>? lastEdit,
    Expression<DateTime?>? briefingEdit,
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
      {Value<int>? slideId,
      Value<String>? name,
      Value<String?>? content,
      Value<SlideData?>? data,
      Value<DateTime?>? lastEdit,
      Value<DateTime?>? briefingEdit}) {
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
      map['content'] = Variable<String?>(content.value);
    }
    if (data.present) {
      final converter = $SlideBackupsTable.$converter0;
      map['data'] = Variable<String?>(converter.mapToSql(data.value));
    }
    if (lastEdit.present) {
      map['last_edit'] = Variable<DateTime?>(lastEdit.value);
    }
    if (briefingEdit.present) {
      map['briefing_edit'] = Variable<DateTime?>(briefingEdit.value);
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
  final String? _alias;
  $SlideBackupsTable(this._db, [this._alias]);
  final VerificationMeta _slideIdMeta = const VerificationMeta('slideId');
  late final GeneratedColumn<int?> slideId = GeneratedColumn<int?>(
      'slide_id', aliasedName, false,
      typeName: 'INTEGER',
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES slides(id) ON DELETE CASCADE');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String?> name = GeneratedColumn<String?>(
      'name', aliasedName, false,
      typeName: 'TEXT', requiredDuringInsert: true);
  final VerificationMeta _contentMeta = const VerificationMeta('content');
  late final GeneratedColumn<String?> content = GeneratedColumn<String?>(
      'content', aliasedName, true,
      typeName: 'TEXT', requiredDuringInsert: false);
  final VerificationMeta _dataMeta = const VerificationMeta('data');
  late final GeneratedColumnWithTypeConverter<SlideData, String?> data =
      GeneratedColumn<String?>('data', aliasedName, true,
              typeName: 'TEXT', requiredDuringInsert: false)
          .withConverter<SlideData>($SlideBackupsTable.$converter0);
  final VerificationMeta _lastEditMeta = const VerificationMeta('lastEdit');
  late final GeneratedColumn<DateTime?> lastEdit = GeneratedColumn<DateTime?>(
      'last_edit', aliasedName, true,
      typeName: 'INTEGER', requiredDuringInsert: false);
  final VerificationMeta _briefingEditMeta =
      const VerificationMeta('briefingEdit');
  late final GeneratedColumn<DateTime?> briefingEdit =
      GeneratedColumn<DateTime?>('briefing_edit', aliasedName, true,
          typeName: 'INTEGER', requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [slideId, name, content, data, lastEdit, briefingEdit];
  @override
  String get aliasedName => _alias ?? 'slide_backups';
  @override
  String get actualTableName => 'slide_backups';
  @override
  VerificationContext validateIntegrity(Insertable<SlideBackup> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slide_id')) {
      context.handle(_slideIdMeta,
          slideId.isAcceptableOrUnknown(data['slide_id']!, _slideIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    context.handle(_dataMeta, const VerificationResult.success());
    if (data.containsKey('last_edit')) {
      context.handle(_lastEditMeta,
          lastEdit.isAcceptableOrUnknown(data['last_edit']!, _lastEditMeta));
    }
    if (data.containsKey('briefing_edit')) {
      context.handle(
          _briefingEditMeta,
          briefingEdit.isAcceptableOrUnknown(
              data['briefing_edit']!, _briefingEditMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slideId};
  @override
  SlideBackup map(Map<String, dynamic> data, {String? tablePrefix}) {
    return SlideBackup.fromData(data, _db,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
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
  late final $BriefingsTable briefings = $BriefingsTable(this);
  late final $SlidesTable slides = $SlidesTable(this);
  late final $SlideBackupsTable slideBackups = $SlideBackupsTable(this);
  late final BriefingsDao briefingsDao = BriefingsDao(this as Database);
  late final SlidesDao slidesDao = SlidesDao(this as Database);
  Future<int> updateSlidePosition(
      int updateValue, int? briefing, int? lowerBound, int? upperBound) {
    return customUpdate(
      'UPDATE slides\n    SET sort_position = sort_position + :updateValue\n    WHERE briefing = :briefing AND sort_position >= :lowerBound AND sort_position <= :upperBound',
      variables: [
        Variable<int>(updateValue),
        Variable<int?>(briefing),
        Variable<int?>(lowerBound),
        Variable<int?>(upperBound)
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
