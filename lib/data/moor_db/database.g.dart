// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $BriefingsTable extends Briefings
    with TableInfo<$BriefingsTable, Briefing> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BriefingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  static const VerificationMeta _lastEditMeta =
      const VerificationMeta('lastEdit');
  @override
  late final GeneratedColumn<DateTime> lastEdit = GeneratedColumn<DateTime>(
      'last_edit', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  static const VerificationMeta _sortPositionMeta =
      const VerificationMeta('sortPosition');
  @override
  late final GeneratedColumn<int> sortPosition = GeneratedColumn<int>(
      'sort_position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _starredMeta =
      const VerificationMeta('starred');
  @override
  late final GeneratedColumn<bool> starred = GeneratedColumn<bool>(
      'starred', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("starred" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, created, lastEdit, sortPosition, starred];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'briefings';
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
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Briefing(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created'])!,
      lastEdit: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_edit'])!,
      sortPosition: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_position'])!,
      starred: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}starred'])!,
    );
  }

  @override
  $BriefingsTable createAlias(String alias) {
    return $BriefingsTable(attachedDatabase, alias);
  }
}

class Briefing extends DataClass implements Insertable<Briefing> {
  final int id;
  final String name;
  final DateTime created;
  final DateTime lastEdit;
  final int sortPosition;
  final bool starred;
  const Briefing(
      {required this.id,
      required this.name,
      required this.created,
      required this.lastEdit,
      required this.sortPosition,
      required this.starred});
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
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
  Briefing copyWithCompanion(BriefingsCompanion data) {
    return Briefing(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      created: data.created.present ? data.created.value : this.created,
      lastEdit: data.lastEdit.present ? data.lastEdit.value : this.lastEdit,
      sortPosition: data.sortPosition.present
          ? data.sortPosition.value
          : this.sortPosition,
      starred: data.starred.present ? data.starred.value : this.starred,
    );
  }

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
  int get hashCode =>
      Object.hash(id, name, created, lastEdit, sortPosition, starred);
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

class $SlidesTable extends Slides with TableInfo<$SlidesTable, Slide> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SlidesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _briefingMeta =
      const VerificationMeta('briefing');
  @override
  late final GeneratedColumn<int> briefing = GeneratedColumn<int>(
      'briefing', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'REFERENCES briefings(id) ON DELETE CASCADE');
  @override
  late final GeneratedColumnWithTypeConverter<SlideType, int> type =
      GeneratedColumn<int>('type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<SlideType>($SlidesTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<SlideData?, String> data =
      GeneratedColumn<String>('data', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<SlideData?>($SlidesTable.$converterdatan);
  static const VerificationMeta _lastEditMeta =
      const VerificationMeta('lastEdit');
  @override
  late final GeneratedColumn<DateTime> lastEdit = GeneratedColumn<DateTime>(
      'last_edit', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: () => DateTime.now());
  static const VerificationMeta _sortPositionMeta =
      const VerificationMeta('sortPosition');
  @override
  late final GeneratedColumn<int> sortPosition = GeneratedColumn<int>(
      'sort_position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
      'deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("deleted" IN (0, 1))'),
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
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'slides';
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
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Slide(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      briefing: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}briefing'])!,
      type: $SlidesTable.$convertertype.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content']),
      data: $SlidesTable.$converterdatan.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])),
      lastEdit: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_edit'])!,
      sortPosition: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_position'])!,
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}deleted'])!,
    );
  }

  @override
  $SlidesTable createAlias(String alias) {
    return $SlidesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SlideType, int, int> $convertertype =
      const EnumIndexConverter<SlideType>(SlideType.values);
  static TypeConverter<SlideData, String> $converterdata =
      const SlideDataConverter();
  static TypeConverter<SlideData?, String?> $converterdatan =
      NullAwareTypeConverter.wrap($converterdata);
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
  const Slide(
      {required this.id,
      required this.briefing,
      required this.type,
      required this.name,
      this.content,
      this.data,
      required this.lastEdit,
      required this.sortPosition,
      required this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['briefing'] = Variable<int>(briefing);
    {
      map['type'] = Variable<int>($SlidesTable.$convertertype.toSql(type));
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || data != null) {
      map['data'] = Variable<String>($SlidesTable.$converterdatan.toSql(data));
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Slide(
      id: serializer.fromJson<int>(json['id']),
      briefing: serializer.fromJson<int>(json['briefing']),
      type: $SlidesTable.$convertertype
          .fromJson(serializer.fromJson<int>(json['type'])),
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'briefing': serializer.toJson<int>(briefing),
      'type': serializer.toJson<int>($SlidesTable.$convertertype.toJson(type)),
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
          Value<String?> content = const Value.absent(),
          Value<SlideData?> data = const Value.absent(),
          DateTime? lastEdit,
          int? sortPosition,
          bool? deleted}) =>
      Slide(
        id: id ?? this.id,
        briefing: briefing ?? this.briefing,
        type: type ?? this.type,
        name: name ?? this.name,
        content: content.present ? content.value : this.content,
        data: data.present ? data.value : this.data,
        lastEdit: lastEdit ?? this.lastEdit,
        sortPosition: sortPosition ?? this.sortPosition,
        deleted: deleted ?? this.deleted,
      );
  Slide copyWithCompanion(SlidesCompanion data) {
    return Slide(
      id: data.id.present ? data.id.value : this.id,
      briefing: data.briefing.present ? data.briefing.value : this.briefing,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      content: data.content.present ? data.content.value : this.content,
      data: data.data.present ? data.data.value : this.data,
      lastEdit: data.lastEdit.present ? data.lastEdit.value : this.lastEdit,
      sortPosition: data.sortPosition.present
          ? data.sortPosition.value
          : this.sortPosition,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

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
  int get hashCode => Object.hash(
      id, briefing, type, name, content, data, lastEdit, sortPosition, deleted);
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
    Expression<int>? type,
    Expression<String>? name,
    Expression<String>? content,
    Expression<String>? data,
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
      map['type'] =
          Variable<int>($SlidesTable.$convertertype.toSql(type.value));
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (data.present) {
      map['data'] =
          Variable<String>($SlidesTable.$converterdatan.toSql(data.value));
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

class $SlideBackupsTable extends SlideBackups
    with TableInfo<$SlideBackupsTable, SlideBackup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SlideBackupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slideIdMeta =
      const VerificationMeta('slideId');
  @override
  late final GeneratedColumn<int> slideId = GeneratedColumn<int>(
      'slide_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES slides(id) ON DELETE CASCADE');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<SlideData?, String> data =
      GeneratedColumn<String>('data', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<SlideData?>($SlideBackupsTable.$converterdatan);
  static const VerificationMeta _lastEditMeta =
      const VerificationMeta('lastEdit');
  @override
  late final GeneratedColumn<DateTime> lastEdit = GeneratedColumn<DateTime>(
      'last_edit', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _briefingEditMeta =
      const VerificationMeta('briefingEdit');
  @override
  late final GeneratedColumn<DateTime> briefingEdit = GeneratedColumn<DateTime>(
      'briefing_edit', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [slideId, name, content, data, lastEdit, briefingEdit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'slide_backups';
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
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SlideBackup(
      slideId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}slide_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content']),
      data: $SlideBackupsTable.$converterdatan.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])),
      lastEdit: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_edit']),
      briefingEdit: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}briefing_edit']),
    );
  }

  @override
  $SlideBackupsTable createAlias(String alias) {
    return $SlideBackupsTable(attachedDatabase, alias);
  }

  static TypeConverter<SlideData, String> $converterdata =
      const SlideDataConverter();
  static TypeConverter<SlideData?, String?> $converterdatan =
      NullAwareTypeConverter.wrap($converterdata);
}

class SlideBackup extends DataClass implements Insertable<SlideBackup> {
  final int slideId;
  final String name;
  final String? content;
  final SlideData? data;
  final DateTime? lastEdit;
  final DateTime? briefingEdit;
  const SlideBackup(
      {required this.slideId,
      required this.name,
      this.content,
      this.data,
      this.lastEdit,
      this.briefingEdit});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slide_id'] = Variable<int>(slideId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || data != null) {
      map['data'] =
          Variable<String>($SlideBackupsTable.$converterdatan.toSql(data));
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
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
    serializer ??= driftRuntimeOptions.defaultSerializer;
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
          Value<String?> content = const Value.absent(),
          Value<SlideData?> data = const Value.absent(),
          Value<DateTime?> lastEdit = const Value.absent(),
          Value<DateTime?> briefingEdit = const Value.absent()}) =>
      SlideBackup(
        slideId: slideId ?? this.slideId,
        name: name ?? this.name,
        content: content.present ? content.value : this.content,
        data: data.present ? data.value : this.data,
        lastEdit: lastEdit.present ? lastEdit.value : this.lastEdit,
        briefingEdit:
            briefingEdit.present ? briefingEdit.value : this.briefingEdit,
      );
  SlideBackup copyWithCompanion(SlideBackupsCompanion data) {
    return SlideBackup(
      slideId: data.slideId.present ? data.slideId.value : this.slideId,
      name: data.name.present ? data.name.value : this.name,
      content: data.content.present ? data.content.value : this.content,
      data: data.data.present ? data.data.value : this.data,
      lastEdit: data.lastEdit.present ? data.lastEdit.value : this.lastEdit,
      briefingEdit: data.briefingEdit.present
          ? data.briefingEdit.value
          : this.briefingEdit,
    );
  }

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
  int get hashCode =>
      Object.hash(slideId, name, content, data, lastEdit, briefingEdit);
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
    Expression<String>? content,
    Expression<String>? data,
    Expression<DateTime>? lastEdit,
    Expression<DateTime>? briefingEdit,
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
      map['content'] = Variable<String>(content.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(
          $SlideBackupsTable.$converterdatan.toSql(data.value));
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

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $BriefingsTable briefings = $BriefingsTable(this);
  late final $SlidesTable slides = $SlidesTable(this);
  late final $SlideBackupsTable slideBackups = $SlideBackupsTable(this);
  late final BriefingsDao briefingsDao = BriefingsDao(this as Database);
  late final SlidesDao slidesDao = SlidesDao(this as Database);
  Future<int> updateSlidePosition(
      int updateValue, int briefing, int lowerBound, int upperBound) {
    return customUpdate(
      'UPDATE slides SET sort_position = sort_position + ?1 WHERE briefing = ?2 AND sort_position >= ?3 AND sort_position <= ?4',
      variables: [
        Variable<int>(updateValue),
        Variable<int>(briefing),
        Variable<int>(lowerBound),
        Variable<int>(upperBound)
      ],
      updates: {slides},
      updateKind: UpdateKind.update,
    );
  }

  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [briefings, slides, slideBackups];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('briefings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('slides', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('slides',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('slide_backups', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$BriefingsTableCreateCompanionBuilder = BriefingsCompanion Function({
  Value<int> id,
  required String name,
  Value<DateTime> created,
  Value<DateTime> lastEdit,
  required int sortPosition,
  Value<bool> starred,
});
typedef $$BriefingsTableUpdateCompanionBuilder = BriefingsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> created,
  Value<DateTime> lastEdit,
  Value<int> sortPosition,
  Value<bool> starred,
});

final class $$BriefingsTableReferences
    extends BaseReferences<_$Database, $BriefingsTable, Briefing> {
  $$BriefingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SlidesTable, List<Slide>> _slidesRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.slides,
          aliasName: $_aliasNameGenerator(db.briefings.id, db.slides.briefing));

  $$SlidesTableProcessedTableManager get slidesRefs {
    final manager = $$SlidesTableTableManager($_db, $_db.slides)
        .filter((f) => f.briefing.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_slidesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$BriefingsTableFilterComposer
    extends Composer<_$Database, $BriefingsTable> {
  $$BriefingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get starred => $composableBuilder(
      column: $table.starred, builder: (column) => ColumnFilters(column));

  Expression<bool> slidesRefs(
      Expression<bool> Function($$SlidesTableFilterComposer f) f) {
    final $$SlidesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.slides,
        getReferencedColumn: (t) => t.briefing,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlidesTableFilterComposer(
              $db: $db,
              $table: $db.slides,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$BriefingsTableOrderingComposer
    extends Composer<_$Database, $BriefingsTable> {
  $$BriefingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get starred => $composableBuilder(
      column: $table.starred, builder: (column) => ColumnOrderings(column));
}

class $$BriefingsTableAnnotationComposer
    extends Composer<_$Database, $BriefingsTable> {
  $$BriefingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get lastEdit =>
      $composableBuilder(column: $table.lastEdit, builder: (column) => column);

  GeneratedColumn<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition, builder: (column) => column);

  GeneratedColumn<bool> get starred =>
      $composableBuilder(column: $table.starred, builder: (column) => column);

  Expression<T> slidesRefs<T extends Object>(
      Expression<T> Function($$SlidesTableAnnotationComposer a) f) {
    final $$SlidesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.slides,
        getReferencedColumn: (t) => t.briefing,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlidesTableAnnotationComposer(
              $db: $db,
              $table: $db.slides,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$BriefingsTableTableManager extends RootTableManager<
    _$Database,
    $BriefingsTable,
    Briefing,
    $$BriefingsTableFilterComposer,
    $$BriefingsTableOrderingComposer,
    $$BriefingsTableAnnotationComposer,
    $$BriefingsTableCreateCompanionBuilder,
    $$BriefingsTableUpdateCompanionBuilder,
    (Briefing, $$BriefingsTableReferences),
    Briefing,
    PrefetchHooks Function({bool slidesRefs})> {
  $$BriefingsTableTableManager(_$Database db, $BriefingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BriefingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BriefingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BriefingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> created = const Value.absent(),
            Value<DateTime> lastEdit = const Value.absent(),
            Value<int> sortPosition = const Value.absent(),
            Value<bool> starred = const Value.absent(),
          }) =>
              BriefingsCompanion(
            id: id,
            name: name,
            created: created,
            lastEdit: lastEdit,
            sortPosition: sortPosition,
            starred: starred,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<DateTime> created = const Value.absent(),
            Value<DateTime> lastEdit = const Value.absent(),
            required int sortPosition,
            Value<bool> starred = const Value.absent(),
          }) =>
              BriefingsCompanion.insert(
            id: id,
            name: name,
            created: created,
            lastEdit: lastEdit,
            sortPosition: sortPosition,
            starred: starred,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$BriefingsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({slidesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (slidesRefs) db.slides],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (slidesRefs)
                    await $_getPrefetchedData<Briefing, $BriefingsTable, Slide>(
                        currentTable: table,
                        referencedTable:
                            $$BriefingsTableReferences._slidesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$BriefingsTableReferences(db, table, p0)
                                .slidesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.briefing == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$BriefingsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $BriefingsTable,
    Briefing,
    $$BriefingsTableFilterComposer,
    $$BriefingsTableOrderingComposer,
    $$BriefingsTableAnnotationComposer,
    $$BriefingsTableCreateCompanionBuilder,
    $$BriefingsTableUpdateCompanionBuilder,
    (Briefing, $$BriefingsTableReferences),
    Briefing,
    PrefetchHooks Function({bool slidesRefs})>;
typedef $$SlidesTableCreateCompanionBuilder = SlidesCompanion Function({
  Value<int> id,
  required int briefing,
  required SlideType type,
  required String name,
  Value<String?> content,
  Value<SlideData?> data,
  Value<DateTime> lastEdit,
  required int sortPosition,
  Value<bool> deleted,
});
typedef $$SlidesTableUpdateCompanionBuilder = SlidesCompanion Function({
  Value<int> id,
  Value<int> briefing,
  Value<SlideType> type,
  Value<String> name,
  Value<String?> content,
  Value<SlideData?> data,
  Value<DateTime> lastEdit,
  Value<int> sortPosition,
  Value<bool> deleted,
});

final class $$SlidesTableReferences
    extends BaseReferences<_$Database, $SlidesTable, Slide> {
  $$SlidesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BriefingsTable _briefingTable(_$Database db) => db.briefings
      .createAlias($_aliasNameGenerator(db.slides.briefing, db.briefings.id));

  $$BriefingsTableProcessedTableManager get briefing {
    final $_column = $_itemColumn<int>('briefing')!;

    final manager = $$BriefingsTableTableManager($_db, $_db.briefings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_briefingTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$SlideBackupsTable, List<SlideBackup>>
      _slideBackupsRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.slideBackups,
              aliasName:
                  $_aliasNameGenerator(db.slides.id, db.slideBackups.slideId));

  $$SlideBackupsTableProcessedTableManager get slideBackupsRefs {
    final manager = $$SlideBackupsTableTableManager($_db, $_db.slideBackups)
        .filter((f) => f.slideId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_slideBackupsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SlidesTableFilterComposer extends Composer<_$Database, $SlidesTable> {
  $$SlidesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SlideType, SlideType, int> get type =>
      $composableBuilder(
          column: $table.type,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SlideData?, SlideData, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));

  $$BriefingsTableFilterComposer get briefing {
    final $$BriefingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.briefing,
        referencedTable: $db.briefings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BriefingsTableFilterComposer(
              $db: $db,
              $table: $db.briefings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> slideBackupsRefs(
      Expression<bool> Function($$SlideBackupsTableFilterComposer f) f) {
    final $$SlideBackupsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.slideBackups,
        getReferencedColumn: (t) => t.slideId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlideBackupsTableFilterComposer(
              $db: $db,
              $table: $db.slideBackups,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SlidesTableOrderingComposer extends Composer<_$Database, $SlidesTable> {
  $$SlidesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));

  $$BriefingsTableOrderingComposer get briefing {
    final $$BriefingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.briefing,
        referencedTable: $db.briefings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BriefingsTableOrderingComposer(
              $db: $db,
              $table: $db.briefings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SlidesTableAnnotationComposer
    extends Composer<_$Database, $SlidesTable> {
  $$SlidesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SlideType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SlideData?, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<DateTime> get lastEdit =>
      $composableBuilder(column: $table.lastEdit, builder: (column) => column);

  GeneratedColumn<int> get sortPosition => $composableBuilder(
      column: $table.sortPosition, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  $$BriefingsTableAnnotationComposer get briefing {
    final $$BriefingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.briefing,
        referencedTable: $db.briefings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BriefingsTableAnnotationComposer(
              $db: $db,
              $table: $db.briefings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> slideBackupsRefs<T extends Object>(
      Expression<T> Function($$SlideBackupsTableAnnotationComposer a) f) {
    final $$SlideBackupsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.slideBackups,
        getReferencedColumn: (t) => t.slideId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlideBackupsTableAnnotationComposer(
              $db: $db,
              $table: $db.slideBackups,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SlidesTableTableManager extends RootTableManager<
    _$Database,
    $SlidesTable,
    Slide,
    $$SlidesTableFilterComposer,
    $$SlidesTableOrderingComposer,
    $$SlidesTableAnnotationComposer,
    $$SlidesTableCreateCompanionBuilder,
    $$SlidesTableUpdateCompanionBuilder,
    (Slide, $$SlidesTableReferences),
    Slide,
    PrefetchHooks Function({bool briefing, bool slideBackupsRefs})> {
  $$SlidesTableTableManager(_$Database db, $SlidesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SlidesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SlidesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SlidesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> briefing = const Value.absent(),
            Value<SlideType> type = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> content = const Value.absent(),
            Value<SlideData?> data = const Value.absent(),
            Value<DateTime> lastEdit = const Value.absent(),
            Value<int> sortPosition = const Value.absent(),
            Value<bool> deleted = const Value.absent(),
          }) =>
              SlidesCompanion(
            id: id,
            briefing: briefing,
            type: type,
            name: name,
            content: content,
            data: data,
            lastEdit: lastEdit,
            sortPosition: sortPosition,
            deleted: deleted,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int briefing,
            required SlideType type,
            required String name,
            Value<String?> content = const Value.absent(),
            Value<SlideData?> data = const Value.absent(),
            Value<DateTime> lastEdit = const Value.absent(),
            required int sortPosition,
            Value<bool> deleted = const Value.absent(),
          }) =>
              SlidesCompanion.insert(
            id: id,
            briefing: briefing,
            type: type,
            name: name,
            content: content,
            data: data,
            lastEdit: lastEdit,
            sortPosition: sortPosition,
            deleted: deleted,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$SlidesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {briefing = false, slideBackupsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (slideBackupsRefs) db.slideBackups],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (briefing) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.briefing,
                    referencedTable: $$SlidesTableReferences._briefingTable(db),
                    referencedColumn:
                        $$SlidesTableReferences._briefingTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (slideBackupsRefs)
                    await $_getPrefetchedData<Slide, $SlidesTable, SlideBackup>(
                        currentTable: table,
                        referencedTable:
                            $$SlidesTableReferences._slideBackupsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SlidesTableReferences(db, table, p0)
                                .slideBackupsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.slideId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SlidesTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SlidesTable,
    Slide,
    $$SlidesTableFilterComposer,
    $$SlidesTableOrderingComposer,
    $$SlidesTableAnnotationComposer,
    $$SlidesTableCreateCompanionBuilder,
    $$SlidesTableUpdateCompanionBuilder,
    (Slide, $$SlidesTableReferences),
    Slide,
    PrefetchHooks Function({bool briefing, bool slideBackupsRefs})>;
typedef $$SlideBackupsTableCreateCompanionBuilder = SlideBackupsCompanion
    Function({
  Value<int> slideId,
  required String name,
  Value<String?> content,
  Value<SlideData?> data,
  Value<DateTime?> lastEdit,
  Value<DateTime?> briefingEdit,
});
typedef $$SlideBackupsTableUpdateCompanionBuilder = SlideBackupsCompanion
    Function({
  Value<int> slideId,
  Value<String> name,
  Value<String?> content,
  Value<SlideData?> data,
  Value<DateTime?> lastEdit,
  Value<DateTime?> briefingEdit,
});

final class $$SlideBackupsTableReferences
    extends BaseReferences<_$Database, $SlideBackupsTable, SlideBackup> {
  $$SlideBackupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SlidesTable _slideIdTable(_$Database db) => db.slides
      .createAlias($_aliasNameGenerator(db.slideBackups.slideId, db.slides.id));

  $$SlidesTableProcessedTableManager get slideId {
    final $_column = $_itemColumn<int>('slide_id')!;

    final manager = $$SlidesTableTableManager($_db, $_db.slides)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_slideIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SlideBackupsTableFilterComposer
    extends Composer<_$Database, $SlideBackupsTable> {
  $$SlideBackupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SlideData?, SlideData, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get briefingEdit => $composableBuilder(
      column: $table.briefingEdit, builder: (column) => ColumnFilters(column));

  $$SlidesTableFilterComposer get slideId {
    final $$SlidesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.slideId,
        referencedTable: $db.slides,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlidesTableFilterComposer(
              $db: $db,
              $table: $db.slides,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SlideBackupsTableOrderingComposer
    extends Composer<_$Database, $SlideBackupsTable> {
  $$SlideBackupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastEdit => $composableBuilder(
      column: $table.lastEdit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get briefingEdit => $composableBuilder(
      column: $table.briefingEdit,
      builder: (column) => ColumnOrderings(column));

  $$SlidesTableOrderingComposer get slideId {
    final $$SlidesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.slideId,
        referencedTable: $db.slides,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlidesTableOrderingComposer(
              $db: $db,
              $table: $db.slides,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SlideBackupsTableAnnotationComposer
    extends Composer<_$Database, $SlideBackupsTable> {
  $$SlideBackupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SlideData?, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<DateTime> get lastEdit =>
      $composableBuilder(column: $table.lastEdit, builder: (column) => column);

  GeneratedColumn<DateTime> get briefingEdit => $composableBuilder(
      column: $table.briefingEdit, builder: (column) => column);

  $$SlidesTableAnnotationComposer get slideId {
    final $$SlidesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.slideId,
        referencedTable: $db.slides,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SlidesTableAnnotationComposer(
              $db: $db,
              $table: $db.slides,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SlideBackupsTableTableManager extends RootTableManager<
    _$Database,
    $SlideBackupsTable,
    SlideBackup,
    $$SlideBackupsTableFilterComposer,
    $$SlideBackupsTableOrderingComposer,
    $$SlideBackupsTableAnnotationComposer,
    $$SlideBackupsTableCreateCompanionBuilder,
    $$SlideBackupsTableUpdateCompanionBuilder,
    (SlideBackup, $$SlideBackupsTableReferences),
    SlideBackup,
    PrefetchHooks Function({bool slideId})> {
  $$SlideBackupsTableTableManager(_$Database db, $SlideBackupsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SlideBackupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SlideBackupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SlideBackupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> slideId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> content = const Value.absent(),
            Value<SlideData?> data = const Value.absent(),
            Value<DateTime?> lastEdit = const Value.absent(),
            Value<DateTime?> briefingEdit = const Value.absent(),
          }) =>
              SlideBackupsCompanion(
            slideId: slideId,
            name: name,
            content: content,
            data: data,
            lastEdit: lastEdit,
            briefingEdit: briefingEdit,
          ),
          createCompanionCallback: ({
            Value<int> slideId = const Value.absent(),
            required String name,
            Value<String?> content = const Value.absent(),
            Value<SlideData?> data = const Value.absent(),
            Value<DateTime?> lastEdit = const Value.absent(),
            Value<DateTime?> briefingEdit = const Value.absent(),
          }) =>
              SlideBackupsCompanion.insert(
            slideId: slideId,
            name: name,
            content: content,
            data: data,
            lastEdit: lastEdit,
            briefingEdit: briefingEdit,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SlideBackupsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({slideId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (slideId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.slideId,
                    referencedTable:
                        $$SlideBackupsTableReferences._slideIdTable(db),
                    referencedColumn:
                        $$SlideBackupsTableReferences._slideIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$SlideBackupsTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SlideBackupsTable,
    SlideBackup,
    $$SlideBackupsTableFilterComposer,
    $$SlideBackupsTableOrderingComposer,
    $$SlideBackupsTableAnnotationComposer,
    $$SlideBackupsTableCreateCompanionBuilder,
    $$SlideBackupsTableUpdateCompanionBuilder,
    (SlideBackup, $$SlideBackupsTableReferences),
    SlideBackup,
    PrefetchHooks Function({bool slideId})>;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$BriefingsTableTableManager get briefings =>
      $$BriefingsTableTableManager(_db, _db.briefings);
  $$SlidesTableTableManager get slides =>
      $$SlidesTableTableManager(_db, _db.slides);
  $$SlideBackupsTableTableManager get slideBackups =>
      $$SlideBackupsTableTableManager(_db, _db.slideBackups);
}
