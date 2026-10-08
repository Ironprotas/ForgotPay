// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbase.dart';

// ignore_for_file: type=lint
class $PayTasksTable extends PayTasks with TableInfo<$PayTasksTable, PayTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationMeta = const VerificationMeta(
    'notification',
  );
  @override
  late final GeneratedColumn<DateTime> notification = GeneratedColumn<DateTime>(
    'notification',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isReplayMeta = const VerificationMeta(
    'isReplay',
  );
  @override
  late final GeneratedColumn<bool> isReplay = GeneratedColumn<bool>(
    'is_replay',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_replay" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    note,
    price,
    notification,
    createdAt,
    isReplay,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pay_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('notification')) {
      context.handle(
        _notificationMeta,
        notification.isAcceptableOrUnknown(
          data['notification']!,
          _notificationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('is_replay')) {
      context.handle(
        _isReplayMeta,
        isReplay.isAcceptableOrUnknown(data['is_replay']!, _isReplayMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PayTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      notification: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}notification'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      isReplay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_replay'],
      )!,
    );
  }

  @override
  $PayTasksTable createAlias(String alias) {
    return $PayTasksTable(attachedDatabase, alias);
  }
}

class PayTask extends DataClass implements Insertable<PayTask> {
  final int id;
  final String name;
  final String? description;
  final String? note;
  final int price;
  final DateTime notification;
  final DateTime createdAt;
  final bool isReplay;
  const PayTask({
    required this.id,
    required this.name,
    this.description,
    this.note,
    required this.price,
    required this.notification,
    required this.createdAt,
    required this.isReplay,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['price'] = Variable<int>(price);
    map['notification'] = Variable<DateTime>(notification);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_replay'] = Variable<bool>(isReplay);
    return map;
  }

  PayTasksCompanion toCompanion(bool nullToAbsent) {
    return PayTasksCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      price: Value(price),
      notification: Value(notification),
      createdAt: Value(createdAt),
      isReplay: Value(isReplay),
    );
  }

  factory PayTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayTask(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      note: serializer.fromJson<String?>(json['note']),
      price: serializer.fromJson<int>(json['price']),
      notification: serializer.fromJson<DateTime>(json['notification']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isReplay: serializer.fromJson<bool>(json['isReplay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'note': serializer.toJson<String?>(note),
      'price': serializer.toJson<int>(price),
      'notification': serializer.toJson<DateTime>(notification),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isReplay': serializer.toJson<bool>(isReplay),
    };
  }

  PayTask copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? price,
    DateTime? notification,
    DateTime? createdAt,
    bool? isReplay,
  }) => PayTask(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    note: note.present ? note.value : this.note,
    price: price ?? this.price,
    notification: notification ?? this.notification,
    createdAt: createdAt ?? this.createdAt,
    isReplay: isReplay ?? this.isReplay,
  );
  PayTask copyWithCompanion(PayTasksCompanion data) {
    return PayTask(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      note: data.note.present ? data.note.value : this.note,
      price: data.price.present ? data.price.value : this.price,
      notification: data.notification.present
          ? data.notification.value
          : this.notification,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isReplay: data.isReplay.present ? data.isReplay.value : this.isReplay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayTask(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('note: $note, ')
          ..write('price: $price, ')
          ..write('notification: $notification, ')
          ..write('createdAt: $createdAt, ')
          ..write('isReplay: $isReplay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    note,
    price,
    notification,
    createdAt,
    isReplay,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayTask &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.note == this.note &&
          other.price == this.price &&
          other.notification == this.notification &&
          other.createdAt == this.createdAt &&
          other.isReplay == this.isReplay);
}

class PayTasksCompanion extends UpdateCompanion<PayTask> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> note;
  final Value<int> price;
  final Value<DateTime> notification;
  final Value<DateTime> createdAt;
  final Value<bool> isReplay;
  const PayTasksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.note = const Value.absent(),
    this.price = const Value.absent(),
    this.notification = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isReplay = const Value.absent(),
  });
  PayTasksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.note = const Value.absent(),
    required int price,
    required DateTime notification,
    this.createdAt = const Value.absent(),
    this.isReplay = const Value.absent(),
  }) : name = Value(name),
       price = Value(price),
       notification = Value(notification);
  static Insertable<PayTask> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? note,
    Expression<int>? price,
    Expression<DateTime>? notification,
    Expression<DateTime>? createdAt,
    Expression<bool>? isReplay,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (note != null) 'note': note,
      if (price != null) 'price': price,
      if (notification != null) 'notification': notification,
      if (createdAt != null) 'created_at': createdAt,
      if (isReplay != null) 'is_replay': isReplay,
    });
  }

  PayTasksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? note,
    Value<int>? price,
    Value<DateTime>? notification,
    Value<DateTime>? createdAt,
    Value<bool>? isReplay,
  }) {
    return PayTasksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      note: note ?? this.note,
      price: price ?? this.price,
      notification: notification ?? this.notification,
      createdAt: createdAt ?? this.createdAt,
      isReplay: isReplay ?? this.isReplay,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (notification.present) {
      map['notification'] = Variable<DateTime>(notification.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isReplay.present) {
      map['is_replay'] = Variable<bool>(isReplay.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayTasksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('note: $note, ')
          ..write('price: $price, ')
          ..write('notification: $notification, ')
          ..write('createdAt: $createdAt, ')
          ..write('isReplay: $isReplay')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PayTasksTable payTasks = $PayTasksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [payTasks];
}

typedef $$PayTasksTableCreateCompanionBuilder =
    PayTasksCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String?> note,
      required int price,
      required DateTime notification,
      Value<DateTime> createdAt,
      Value<bool> isReplay,
    });
typedef $$PayTasksTableUpdateCompanionBuilder =
    PayTasksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String?> note,
      Value<int> price,
      Value<DateTime> notification,
      Value<DateTime> createdAt,
      Value<bool> isReplay,
    });

class $$PayTasksTableFilterComposer
    extends Composer<_$AppDatabase, $PayTasksTable> {
  $$PayTasksTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get notification => $composableBuilder(
    column: $table.notification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReplay => $composableBuilder(
    column: $table.isReplay,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PayTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $PayTasksTable> {
  $$PayTasksTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get notification => $composableBuilder(
    column: $table.notification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReplay => $composableBuilder(
    column: $table.isReplay,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PayTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayTasksTable> {
  $$PayTasksTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<DateTime> get notification => $composableBuilder(
    column: $table.notification,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isReplay =>
      $composableBuilder(column: $table.isReplay, builder: (column) => column);
}

class $$PayTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayTasksTable,
          PayTask,
          $$PayTasksTableFilterComposer,
          $$PayTasksTableOrderingComposer,
          $$PayTasksTableAnnotationComposer,
          $$PayTasksTableCreateCompanionBuilder,
          $$PayTasksTableUpdateCompanionBuilder,
          (PayTask, BaseReferences<_$AppDatabase, $PayTasksTable, PayTask>),
          PayTask,
          PrefetchHooks Function()
        > {
  $$PayTasksTableTableManager(_$AppDatabase db, $PayTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<DateTime> notification = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isReplay = const Value.absent(),
              }) => PayTasksCompanion(
                id: id,
                name: name,
                description: description,
                note: note,
                price: price,
                notification: notification,
                createdAt: createdAt,
                isReplay: isReplay,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int price,
                required DateTime notification,
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> isReplay = const Value.absent(),
              }) => PayTasksCompanion.insert(
                id: id,
                name: name,
                description: description,
                note: note,
                price: price,
                notification: notification,
                createdAt: createdAt,
                isReplay: isReplay,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayTasksTable, PayTask>(table),
                  BaseReferences<_$AppDatabase, $PayTasksTable, PayTask>(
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

typedef $$PayTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayTasksTable,
      PayTask,
      $$PayTasksTableFilterComposer,
      $$PayTasksTableOrderingComposer,
      $$PayTasksTableAnnotationComposer,
      $$PayTasksTableCreateCompanionBuilder,
      $$PayTasksTableUpdateCompanionBuilder,
      (PayTask, BaseReferences<_$AppDatabase, $PayTasksTable, PayTask>),
      PayTask,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PayTasksTableTableManager get payTasks =>
      $$PayTasksTableTableManager(_db, _db.payTasks);
}
