// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TripRecordsTable extends TripRecords
    with TableInfo<$TripRecordsTable, TripRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMsMeta = const VerificationMeta(
    'startedAtMs',
  );
  @override
  late final GeneratedColumn<int> startedAtMs = GeneratedColumn<int>(
    'started_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMsMeta = const VerificationMeta(
    'endedAtMs',
  );
  @override
  late final GeneratedColumn<int> endedAtMs = GeneratedColumn<int>(
    'ended_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interruptReasonMeta = const VerificationMeta(
    'interruptReason',
  );
  @override
  late final GeneratedColumn<String> interruptReason = GeneratedColumn<String>(
    'interrupt_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSeqMeta = const VerificationMeta(
    'lastSeq',
  );
  @override
  late final GeneratedColumn<int> lastSeq = GeneratedColumn<int>(
    'last_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _syncedSeqMeta = const VerificationMeta(
    'syncedSeq',
  );
  @override
  late final GeneratedColumn<int> syncedSeq = GeneratedColumn<int>(
    'synced_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _metaVersionMeta = const VerificationMeta(
    'metaVersion',
  );
  @override
  late final GeneratedColumn<int> metaVersion = GeneratedColumn<int>(
    'meta_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _syncedMetaVersionMeta = const VerificationMeta(
    'syncedMetaVersion',
  );
  @override
  late final GeneratedColumn<int> syncedMetaVersion = GeneratedColumn<int>(
    'synced_meta_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _journalDeletedMeta = const VerificationMeta(
    'journalDeleted',
  );
  @override
  late final GeneratedColumn<bool> journalDeleted = GeneratedColumn<bool>(
    'journal_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("journal_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAtMs,
    endedAtMs,
    status,
    interruptReason,
    distanceM,
    lastSeq,
    syncedSeq,
    metaVersion,
    syncedMetaVersion,
    journalDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at_ms')) {
      context.handle(
        _startedAtMsMeta,
        startedAtMs.isAcceptableOrUnknown(
          data['started_at_ms']!,
          _startedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedAtMsMeta);
    }
    if (data.containsKey('ended_at_ms')) {
      context.handle(
        _endedAtMsMeta,
        endedAtMs.isAcceptableOrUnknown(data['ended_at_ms']!, _endedAtMsMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('interrupt_reason')) {
      context.handle(
        _interruptReasonMeta,
        interruptReason.isAcceptableOrUnknown(
          data['interrupt_reason']!,
          _interruptReasonMeta,
        ),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('last_seq')) {
      context.handle(
        _lastSeqMeta,
        lastSeq.isAcceptableOrUnknown(data['last_seq']!, _lastSeqMeta),
      );
    }
    if (data.containsKey('synced_seq')) {
      context.handle(
        _syncedSeqMeta,
        syncedSeq.isAcceptableOrUnknown(data['synced_seq']!, _syncedSeqMeta),
      );
    }
    if (data.containsKey('meta_version')) {
      context.handle(
        _metaVersionMeta,
        metaVersion.isAcceptableOrUnknown(
          data['meta_version']!,
          _metaVersionMeta,
        ),
      );
    }
    if (data.containsKey('synced_meta_version')) {
      context.handle(
        _syncedMetaVersionMeta,
        syncedMetaVersion.isAcceptableOrUnknown(
          data['synced_meta_version']!,
          _syncedMetaVersionMeta,
        ),
      );
    }
    if (data.containsKey('journal_deleted')) {
      context.handle(
        _journalDeletedMeta,
        journalDeleted.isAcceptableOrUnknown(
          data['journal_deleted']!,
          _journalDeletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_ms'],
      )!,
      endedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at_ms'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      interruptReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interrupt_reason'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      ),
      lastSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_seq'],
      )!,
      syncedSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_seq'],
      )!,
      metaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meta_version'],
      )!,
      syncedMetaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_meta_version'],
      )!,
      journalDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}journal_deleted'],
      )!,
    );
  }

  @override
  $TripRecordsTable createAlias(String alias) {
    return $TripRecordsTable(attachedDatabase, alias);
  }
}

class TripRow extends DataClass implements Insertable<TripRow> {
  /// Id do native tạo (UUID) – cũng là id trên server.
  final String id;
  final int startedAtMs;
  final int? endedAtMs;

  /// `recording` / `interrupted` / `finished`.
  final String status;
  final String? interruptReason;
  final double? distanceM;

  /// seq lớn nhất đã nhập từ journal.
  final int lastSeq;

  /// seq server xác nhận có đủ (liền mạch từ 1) – gửi tiếp từ `syncedSeq + 1`.
  final int syncedSeq;

  /// Tăng mỗi lần thông tin chuyến đổi. Gửi xong ghi lại bản đã gửi: đổi trong
  /// lúc đang gửi vẫn còn chênh → gửi lại, không mất cập nhật.
  final int metaVersion;
  final int syncedMetaVersion;

  /// Journal native đã xoá (đã nhập đủ, chuyến đã kết thúc).
  final bool journalDeleted;
  const TripRow({
    required this.id,
    required this.startedAtMs,
    this.endedAtMs,
    required this.status,
    this.interruptReason,
    this.distanceM,
    required this.lastSeq,
    required this.syncedSeq,
    required this.metaVersion,
    required this.syncedMetaVersion,
    required this.journalDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at_ms'] = Variable<int>(startedAtMs);
    if (!nullToAbsent || endedAtMs != null) {
      map['ended_at_ms'] = Variable<int>(endedAtMs);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || interruptReason != null) {
      map['interrupt_reason'] = Variable<String>(interruptReason);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<double>(distanceM);
    }
    map['last_seq'] = Variable<int>(lastSeq);
    map['synced_seq'] = Variable<int>(syncedSeq);
    map['meta_version'] = Variable<int>(metaVersion);
    map['synced_meta_version'] = Variable<int>(syncedMetaVersion);
    map['journal_deleted'] = Variable<bool>(journalDeleted);
    return map;
  }

  TripRecordsCompanion toCompanion(bool nullToAbsent) {
    return TripRecordsCompanion(
      id: Value(id),
      startedAtMs: Value(startedAtMs),
      endedAtMs: endedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAtMs),
      status: Value(status),
      interruptReason: interruptReason == null && nullToAbsent
          ? const Value.absent()
          : Value(interruptReason),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      lastSeq: Value(lastSeq),
      syncedSeq: Value(syncedSeq),
      metaVersion: Value(metaVersion),
      syncedMetaVersion: Value(syncedMetaVersion),
      journalDeleted: Value(journalDeleted),
    );
  }

  factory TripRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripRow(
      id: serializer.fromJson<String>(json['id']),
      startedAtMs: serializer.fromJson<int>(json['startedAtMs']),
      endedAtMs: serializer.fromJson<int?>(json['endedAtMs']),
      status: serializer.fromJson<String>(json['status']),
      interruptReason: serializer.fromJson<String?>(json['interruptReason']),
      distanceM: serializer.fromJson<double?>(json['distanceM']),
      lastSeq: serializer.fromJson<int>(json['lastSeq']),
      syncedSeq: serializer.fromJson<int>(json['syncedSeq']),
      metaVersion: serializer.fromJson<int>(json['metaVersion']),
      syncedMetaVersion: serializer.fromJson<int>(json['syncedMetaVersion']),
      journalDeleted: serializer.fromJson<bool>(json['journalDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAtMs': serializer.toJson<int>(startedAtMs),
      'endedAtMs': serializer.toJson<int?>(endedAtMs),
      'status': serializer.toJson<String>(status),
      'interruptReason': serializer.toJson<String?>(interruptReason),
      'distanceM': serializer.toJson<double?>(distanceM),
      'lastSeq': serializer.toJson<int>(lastSeq),
      'syncedSeq': serializer.toJson<int>(syncedSeq),
      'metaVersion': serializer.toJson<int>(metaVersion),
      'syncedMetaVersion': serializer.toJson<int>(syncedMetaVersion),
      'journalDeleted': serializer.toJson<bool>(journalDeleted),
    };
  }

  TripRow copyWith({
    String? id,
    int? startedAtMs,
    Value<int?> endedAtMs = const Value.absent(),
    String? status,
    Value<String?> interruptReason = const Value.absent(),
    Value<double?> distanceM = const Value.absent(),
    int? lastSeq,
    int? syncedSeq,
    int? metaVersion,
    int? syncedMetaVersion,
    bool? journalDeleted,
  }) => TripRow(
    id: id ?? this.id,
    startedAtMs: startedAtMs ?? this.startedAtMs,
    endedAtMs: endedAtMs.present ? endedAtMs.value : this.endedAtMs,
    status: status ?? this.status,
    interruptReason: interruptReason.present
        ? interruptReason.value
        : this.interruptReason,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    lastSeq: lastSeq ?? this.lastSeq,
    syncedSeq: syncedSeq ?? this.syncedSeq,
    metaVersion: metaVersion ?? this.metaVersion,
    syncedMetaVersion: syncedMetaVersion ?? this.syncedMetaVersion,
    journalDeleted: journalDeleted ?? this.journalDeleted,
  );
  TripRow copyWithCompanion(TripRecordsCompanion data) {
    return TripRow(
      id: data.id.present ? data.id.value : this.id,
      startedAtMs: data.startedAtMs.present
          ? data.startedAtMs.value
          : this.startedAtMs,
      endedAtMs: data.endedAtMs.present ? data.endedAtMs.value : this.endedAtMs,
      status: data.status.present ? data.status.value : this.status,
      interruptReason: data.interruptReason.present
          ? data.interruptReason.value
          : this.interruptReason,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      lastSeq: data.lastSeq.present ? data.lastSeq.value : this.lastSeq,
      syncedSeq: data.syncedSeq.present ? data.syncedSeq.value : this.syncedSeq,
      metaVersion: data.metaVersion.present
          ? data.metaVersion.value
          : this.metaVersion,
      syncedMetaVersion: data.syncedMetaVersion.present
          ? data.syncedMetaVersion.value
          : this.syncedMetaVersion,
      journalDeleted: data.journalDeleted.present
          ? data.journalDeleted.value
          : this.journalDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripRow(')
          ..write('id: $id, ')
          ..write('startedAtMs: $startedAtMs, ')
          ..write('endedAtMs: $endedAtMs, ')
          ..write('status: $status, ')
          ..write('interruptReason: $interruptReason, ')
          ..write('distanceM: $distanceM, ')
          ..write('lastSeq: $lastSeq, ')
          ..write('syncedSeq: $syncedSeq, ')
          ..write('metaVersion: $metaVersion, ')
          ..write('syncedMetaVersion: $syncedMetaVersion, ')
          ..write('journalDeleted: $journalDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAtMs,
    endedAtMs,
    status,
    interruptReason,
    distanceM,
    lastSeq,
    syncedSeq,
    metaVersion,
    syncedMetaVersion,
    journalDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripRow &&
          other.id == this.id &&
          other.startedAtMs == this.startedAtMs &&
          other.endedAtMs == this.endedAtMs &&
          other.status == this.status &&
          other.interruptReason == this.interruptReason &&
          other.distanceM == this.distanceM &&
          other.lastSeq == this.lastSeq &&
          other.syncedSeq == this.syncedSeq &&
          other.metaVersion == this.metaVersion &&
          other.syncedMetaVersion == this.syncedMetaVersion &&
          other.journalDeleted == this.journalDeleted);
}

class TripRecordsCompanion extends UpdateCompanion<TripRow> {
  final Value<String> id;
  final Value<int> startedAtMs;
  final Value<int?> endedAtMs;
  final Value<String> status;
  final Value<String?> interruptReason;
  final Value<double?> distanceM;
  final Value<int> lastSeq;
  final Value<int> syncedSeq;
  final Value<int> metaVersion;
  final Value<int> syncedMetaVersion;
  final Value<bool> journalDeleted;
  final Value<int> rowid;
  const TripRecordsCompanion({
    this.id = const Value.absent(),
    this.startedAtMs = const Value.absent(),
    this.endedAtMs = const Value.absent(),
    this.status = const Value.absent(),
    this.interruptReason = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.lastSeq = const Value.absent(),
    this.syncedSeq = const Value.absent(),
    this.metaVersion = const Value.absent(),
    this.syncedMetaVersion = const Value.absent(),
    this.journalDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripRecordsCompanion.insert({
    required String id,
    required int startedAtMs,
    this.endedAtMs = const Value.absent(),
    required String status,
    this.interruptReason = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.lastSeq = const Value.absent(),
    this.syncedSeq = const Value.absent(),
    this.metaVersion = const Value.absent(),
    this.syncedMetaVersion = const Value.absent(),
    this.journalDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAtMs = Value(startedAtMs),
       status = Value(status);
  static Insertable<TripRow> custom({
    Expression<String>? id,
    Expression<int>? startedAtMs,
    Expression<int>? endedAtMs,
    Expression<String>? status,
    Expression<String>? interruptReason,
    Expression<double>? distanceM,
    Expression<int>? lastSeq,
    Expression<int>? syncedSeq,
    Expression<int>? metaVersion,
    Expression<int>? syncedMetaVersion,
    Expression<bool>? journalDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAtMs != null) 'started_at_ms': startedAtMs,
      if (endedAtMs != null) 'ended_at_ms': endedAtMs,
      if (status != null) 'status': status,
      if (interruptReason != null) 'interrupt_reason': interruptReason,
      if (distanceM != null) 'distance_m': distanceM,
      if (lastSeq != null) 'last_seq': lastSeq,
      if (syncedSeq != null) 'synced_seq': syncedSeq,
      if (metaVersion != null) 'meta_version': metaVersion,
      if (syncedMetaVersion != null) 'synced_meta_version': syncedMetaVersion,
      if (journalDeleted != null) 'journal_deleted': journalDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripRecordsCompanion copyWith({
    Value<String>? id,
    Value<int>? startedAtMs,
    Value<int?>? endedAtMs,
    Value<String>? status,
    Value<String?>? interruptReason,
    Value<double?>? distanceM,
    Value<int>? lastSeq,
    Value<int>? syncedSeq,
    Value<int>? metaVersion,
    Value<int>? syncedMetaVersion,
    Value<bool>? journalDeleted,
    Value<int>? rowid,
  }) {
    return TripRecordsCompanion(
      id: id ?? this.id,
      startedAtMs: startedAtMs ?? this.startedAtMs,
      endedAtMs: endedAtMs ?? this.endedAtMs,
      status: status ?? this.status,
      interruptReason: interruptReason ?? this.interruptReason,
      distanceM: distanceM ?? this.distanceM,
      lastSeq: lastSeq ?? this.lastSeq,
      syncedSeq: syncedSeq ?? this.syncedSeq,
      metaVersion: metaVersion ?? this.metaVersion,
      syncedMetaVersion: syncedMetaVersion ?? this.syncedMetaVersion,
      journalDeleted: journalDeleted ?? this.journalDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAtMs.present) {
      map['started_at_ms'] = Variable<int>(startedAtMs.value);
    }
    if (endedAtMs.present) {
      map['ended_at_ms'] = Variable<int>(endedAtMs.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (interruptReason.present) {
      map['interrupt_reason'] = Variable<String>(interruptReason.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (lastSeq.present) {
      map['last_seq'] = Variable<int>(lastSeq.value);
    }
    if (syncedSeq.present) {
      map['synced_seq'] = Variable<int>(syncedSeq.value);
    }
    if (metaVersion.present) {
      map['meta_version'] = Variable<int>(metaVersion.value);
    }
    if (syncedMetaVersion.present) {
      map['synced_meta_version'] = Variable<int>(syncedMetaVersion.value);
    }
    if (journalDeleted.present) {
      map['journal_deleted'] = Variable<bool>(journalDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripRecordsCompanion(')
          ..write('id: $id, ')
          ..write('startedAtMs: $startedAtMs, ')
          ..write('endedAtMs: $endedAtMs, ')
          ..write('status: $status, ')
          ..write('interruptReason: $interruptReason, ')
          ..write('distanceM: $distanceM, ')
          ..write('lastSeq: $lastSeq, ')
          ..write('syncedSeq: $syncedSeq, ')
          ..write('metaVersion: $metaVersion, ')
          ..write('syncedMetaVersion: $syncedMetaVersion, ')
          ..write('journalDeleted: $journalDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TripPointsTable extends TripPoints
    with TableInfo<$TripPointsTable, TripPointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMsMeta = const VerificationMeta(
    'recordedAtMs',
  );
  @override
  late final GeneratedColumn<int> recordedAtMs = GeneratedColumn<int>(
    'recorded_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speedMpsMeta = const VerificationMeta(
    'speedMps',
  );
  @override
  late final GeneratedColumn<double> speedMps = GeneratedColumn<double>(
    'speed_mps',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headingDegMeta = const VerificationMeta(
    'headingDeg',
  );
  @override
  late final GeneratedColumn<double> headingDeg = GeneratedColumn<double>(
    'heading_deg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMMeta = const VerificationMeta(
    'accuracyM',
  );
  @override
  late final GeneratedColumn<double> accuracyM = GeneratedColumn<double>(
    'accuracy_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    tripId,
    seq,
    lat,
    lng,
    recordedAtMs,
    speedMps,
    headingDeg,
    accuracyM,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'track_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripPointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    if (data.containsKey('recorded_at_ms')) {
      context.handle(
        _recordedAtMsMeta,
        recordedAtMs.isAcceptableOrUnknown(
          data['recorded_at_ms']!,
          _recordedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMsMeta);
    }
    if (data.containsKey('speed_mps')) {
      context.handle(
        _speedMpsMeta,
        speedMps.isAcceptableOrUnknown(data['speed_mps']!, _speedMpsMeta),
      );
    }
    if (data.containsKey('heading_deg')) {
      context.handle(
        _headingDegMeta,
        headingDeg.isAcceptableOrUnknown(data['heading_deg']!, _headingDegMeta),
      );
    }
    if (data.containsKey('accuracy_m')) {
      context.handle(
        _accuracyMMeta,
        accuracyM.isAcceptableOrUnknown(data['accuracy_m']!, _accuracyMMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tripId, seq};
  @override
  TripPointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripPointRow(
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      recordedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at_ms'],
      )!,
      speedMps: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_mps'],
      ),
      headingDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}heading_deg'],
      ),
      accuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_m'],
      ),
    );
  }

  @override
  $TripPointsTable createAlias(String alias) {
    return $TripPointsTable(attachedDatabase, alias);
  }
}

class TripPointRow extends DataClass implements Insertable<TripPointRow> {
  final String tripId;
  final int seq;
  final double lat;
  final double lng;

  /// Giờ GPS (ms, UTC).
  final int recordedAtMs;
  final double? speedMps;
  final double? headingDeg;
  final double? accuracyM;
  const TripPointRow({
    required this.tripId,
    required this.seq,
    required this.lat,
    required this.lng,
    required this.recordedAtMs,
    this.speedMps,
    this.headingDeg,
    this.accuracyM,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trip_id'] = Variable<String>(tripId);
    map['seq'] = Variable<int>(seq);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    map['recorded_at_ms'] = Variable<int>(recordedAtMs);
    if (!nullToAbsent || speedMps != null) {
      map['speed_mps'] = Variable<double>(speedMps);
    }
    if (!nullToAbsent || headingDeg != null) {
      map['heading_deg'] = Variable<double>(headingDeg);
    }
    if (!nullToAbsent || accuracyM != null) {
      map['accuracy_m'] = Variable<double>(accuracyM);
    }
    return map;
  }

  TripPointsCompanion toCompanion(bool nullToAbsent) {
    return TripPointsCompanion(
      tripId: Value(tripId),
      seq: Value(seq),
      lat: Value(lat),
      lng: Value(lng),
      recordedAtMs: Value(recordedAtMs),
      speedMps: speedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(speedMps),
      headingDeg: headingDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(headingDeg),
      accuracyM: accuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyM),
    );
  }

  factory TripPointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripPointRow(
      tripId: serializer.fromJson<String>(json['tripId']),
      seq: serializer.fromJson<int>(json['seq']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      recordedAtMs: serializer.fromJson<int>(json['recordedAtMs']),
      speedMps: serializer.fromJson<double?>(json['speedMps']),
      headingDeg: serializer.fromJson<double?>(json['headingDeg']),
      accuracyM: serializer.fromJson<double?>(json['accuracyM']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tripId': serializer.toJson<String>(tripId),
      'seq': serializer.toJson<int>(seq),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'recordedAtMs': serializer.toJson<int>(recordedAtMs),
      'speedMps': serializer.toJson<double?>(speedMps),
      'headingDeg': serializer.toJson<double?>(headingDeg),
      'accuracyM': serializer.toJson<double?>(accuracyM),
    };
  }

  TripPointRow copyWith({
    String? tripId,
    int? seq,
    double? lat,
    double? lng,
    int? recordedAtMs,
    Value<double?> speedMps = const Value.absent(),
    Value<double?> headingDeg = const Value.absent(),
    Value<double?> accuracyM = const Value.absent(),
  }) => TripPointRow(
    tripId: tripId ?? this.tripId,
    seq: seq ?? this.seq,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    recordedAtMs: recordedAtMs ?? this.recordedAtMs,
    speedMps: speedMps.present ? speedMps.value : this.speedMps,
    headingDeg: headingDeg.present ? headingDeg.value : this.headingDeg,
    accuracyM: accuracyM.present ? accuracyM.value : this.accuracyM,
  );
  TripPointRow copyWithCompanion(TripPointsCompanion data) {
    return TripPointRow(
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      seq: data.seq.present ? data.seq.value : this.seq,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      recordedAtMs: data.recordedAtMs.present
          ? data.recordedAtMs.value
          : this.recordedAtMs,
      speedMps: data.speedMps.present ? data.speedMps.value : this.speedMps,
      headingDeg: data.headingDeg.present
          ? data.headingDeg.value
          : this.headingDeg,
      accuracyM: data.accuracyM.present ? data.accuracyM.value : this.accuracyM,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripPointRow(')
          ..write('tripId: $tripId, ')
          ..write('seq: $seq, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('recordedAtMs: $recordedAtMs, ')
          ..write('speedMps: $speedMps, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('accuracyM: $accuracyM')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    tripId,
    seq,
    lat,
    lng,
    recordedAtMs,
    speedMps,
    headingDeg,
    accuracyM,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripPointRow &&
          other.tripId == this.tripId &&
          other.seq == this.seq &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.recordedAtMs == this.recordedAtMs &&
          other.speedMps == this.speedMps &&
          other.headingDeg == this.headingDeg &&
          other.accuracyM == this.accuracyM);
}

class TripPointsCompanion extends UpdateCompanion<TripPointRow> {
  final Value<String> tripId;
  final Value<int> seq;
  final Value<double> lat;
  final Value<double> lng;
  final Value<int> recordedAtMs;
  final Value<double?> speedMps;
  final Value<double?> headingDeg;
  final Value<double?> accuracyM;
  final Value<int> rowid;
  const TripPointsCompanion({
    this.tripId = const Value.absent(),
    this.seq = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.recordedAtMs = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.headingDeg = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripPointsCompanion.insert({
    required String tripId,
    required int seq,
    required double lat,
    required double lng,
    required int recordedAtMs,
    this.speedMps = const Value.absent(),
    this.headingDeg = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tripId = Value(tripId),
       seq = Value(seq),
       lat = Value(lat),
       lng = Value(lng),
       recordedAtMs = Value(recordedAtMs);
  static Insertable<TripPointRow> custom({
    Expression<String>? tripId,
    Expression<int>? seq,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<int>? recordedAtMs,
    Expression<double>? speedMps,
    Expression<double>? headingDeg,
    Expression<double>? accuracyM,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tripId != null) 'trip_id': tripId,
      if (seq != null) 'seq': seq,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (recordedAtMs != null) 'recorded_at_ms': recordedAtMs,
      if (speedMps != null) 'speed_mps': speedMps,
      if (headingDeg != null) 'heading_deg': headingDeg,
      if (accuracyM != null) 'accuracy_m': accuracyM,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripPointsCompanion copyWith({
    Value<String>? tripId,
    Value<int>? seq,
    Value<double>? lat,
    Value<double>? lng,
    Value<int>? recordedAtMs,
    Value<double?>? speedMps,
    Value<double?>? headingDeg,
    Value<double?>? accuracyM,
    Value<int>? rowid,
  }) {
    return TripPointsCompanion(
      tripId: tripId ?? this.tripId,
      seq: seq ?? this.seq,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      recordedAtMs: recordedAtMs ?? this.recordedAtMs,
      speedMps: speedMps ?? this.speedMps,
      headingDeg: headingDeg ?? this.headingDeg,
      accuracyM: accuracyM ?? this.accuracyM,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (recordedAtMs.present) {
      map['recorded_at_ms'] = Variable<int>(recordedAtMs.value);
    }
    if (speedMps.present) {
      map['speed_mps'] = Variable<double>(speedMps.value);
    }
    if (headingDeg.present) {
      map['heading_deg'] = Variable<double>(headingDeg.value);
    }
    if (accuracyM.present) {
      map['accuracy_m'] = Variable<double>(accuracyM.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripPointsCompanion(')
          ..write('tripId: $tripId, ')
          ..write('seq: $seq, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('recordedAtMs: $recordedAtMs, ')
          ..write('speedMps: $speedMps, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncJobsTable extends SyncJobs
    with TableInfo<$SyncJobsTable, SyncJobRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncJobsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextAttemptAtMsMeta = const VerificationMeta(
    'nextAttemptAtMs',
  );
  @override
  late final GeneratedColumn<int> nextAttemptAtMs = GeneratedColumn<int>(
    'next_attempt_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _failedMeta = const VerificationMeta('failed');
  @override
  late final GeneratedColumn<bool> failed = GeneratedColumn<bool>(
    'failed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("failed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    key,
    attempts,
    nextAttemptAtMs,
    lastError,
    failed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_jobs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncJobRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('next_attempt_at_ms')) {
      context.handle(
        _nextAttemptAtMsMeta,
        nextAttemptAtMs.isAcceptableOrUnknown(
          data['next_attempt_at_ms']!,
          _nextAttemptAtMsMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('failed')) {
      context.handle(
        _failedMeta,
        failed.isAcceptableOrUnknown(data['failed']!, _failedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SyncJobRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncJobRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      nextAttemptAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_attempt_at_ms'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      failed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}failed'],
      )!,
    );
  }

  @override
  $SyncJobsTable createAlias(String alias) {
    return $SyncJobsTable(attachedDatabase, alias);
  }
}

class SyncJobRow extends DataClass implements Insertable<SyncJobRow> {
  /// `<loại>:<id>`, vd `trip:7f3c…`.
  final String key;
  final int attempts;
  final int nextAttemptAtMs;
  final String? lastError;

  /// Lỗi không thử lại được (4xx): dừng tới khi người dùng bấm thử lại.
  final bool failed;
  const SyncJobRow({
    required this.key,
    required this.attempts,
    required this.nextAttemptAtMs,
    this.lastError,
    required this.failed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['attempts'] = Variable<int>(attempts);
    map['next_attempt_at_ms'] = Variable<int>(nextAttemptAtMs);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['failed'] = Variable<bool>(failed);
    return map;
  }

  SyncJobsCompanion toCompanion(bool nullToAbsent) {
    return SyncJobsCompanion(
      key: Value(key),
      attempts: Value(attempts),
      nextAttemptAtMs: Value(nextAttemptAtMs),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      failed: Value(failed),
    );
  }

  factory SyncJobRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncJobRow(
      key: serializer.fromJson<String>(json['key']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextAttemptAtMs: serializer.fromJson<int>(json['nextAttemptAtMs']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      failed: serializer.fromJson<bool>(json['failed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'attempts': serializer.toJson<int>(attempts),
      'nextAttemptAtMs': serializer.toJson<int>(nextAttemptAtMs),
      'lastError': serializer.toJson<String?>(lastError),
      'failed': serializer.toJson<bool>(failed),
    };
  }

  SyncJobRow copyWith({
    String? key,
    int? attempts,
    int? nextAttemptAtMs,
    Value<String?> lastError = const Value.absent(),
    bool? failed,
  }) => SyncJobRow(
    key: key ?? this.key,
    attempts: attempts ?? this.attempts,
    nextAttemptAtMs: nextAttemptAtMs ?? this.nextAttemptAtMs,
    lastError: lastError.present ? lastError.value : this.lastError,
    failed: failed ?? this.failed,
  );
  SyncJobRow copyWithCompanion(SyncJobsCompanion data) {
    return SyncJobRow(
      key: data.key.present ? data.key.value : this.key,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextAttemptAtMs: data.nextAttemptAtMs.present
          ? data.nextAttemptAtMs.value
          : this.nextAttemptAtMs,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      failed: data.failed.present ? data.failed.value : this.failed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncJobRow(')
          ..write('key: $key, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAtMs: $nextAttemptAtMs, ')
          ..write('lastError: $lastError, ')
          ..write('failed: $failed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(key, attempts, nextAttemptAtMs, lastError, failed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncJobRow &&
          other.key == this.key &&
          other.attempts == this.attempts &&
          other.nextAttemptAtMs == this.nextAttemptAtMs &&
          other.lastError == this.lastError &&
          other.failed == this.failed);
}

class SyncJobsCompanion extends UpdateCompanion<SyncJobRow> {
  final Value<String> key;
  final Value<int> attempts;
  final Value<int> nextAttemptAtMs;
  final Value<String?> lastError;
  final Value<bool> failed;
  final Value<int> rowid;
  const SyncJobsCompanion({
    this.key = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextAttemptAtMs = const Value.absent(),
    this.lastError = const Value.absent(),
    this.failed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncJobsCompanion.insert({
    required String key,
    this.attempts = const Value.absent(),
    this.nextAttemptAtMs = const Value.absent(),
    this.lastError = const Value.absent(),
    this.failed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key);
  static Insertable<SyncJobRow> custom({
    Expression<String>? key,
    Expression<int>? attempts,
    Expression<int>? nextAttemptAtMs,
    Expression<String>? lastError,
    Expression<bool>? failed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (attempts != null) 'attempts': attempts,
      if (nextAttemptAtMs != null) 'next_attempt_at_ms': nextAttemptAtMs,
      if (lastError != null) 'last_error': lastError,
      if (failed != null) 'failed': failed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncJobsCompanion copyWith({
    Value<String>? key,
    Value<int>? attempts,
    Value<int>? nextAttemptAtMs,
    Value<String?>? lastError,
    Value<bool>? failed,
    Value<int>? rowid,
  }) {
    return SyncJobsCompanion(
      key: key ?? this.key,
      attempts: attempts ?? this.attempts,
      nextAttemptAtMs: nextAttemptAtMs ?? this.nextAttemptAtMs,
      lastError: lastError ?? this.lastError,
      failed: failed ?? this.failed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextAttemptAtMs.present) {
      map['next_attempt_at_ms'] = Variable<int>(nextAttemptAtMs.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (failed.present) {
      map['failed'] = Variable<bool>(failed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncJobsCompanion(')
          ..write('key: $key, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAtMs: $nextAttemptAtMs, ')
          ..write('lastError: $lastError, ')
          ..write('failed: $failed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TripRecordsTable tripRecords = $TripRecordsTable(this);
  late final $TripPointsTable tripPoints = $TripPointsTable(this);
  late final $SyncJobsTable syncJobs = $SyncJobsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tripRecords,
    tripPoints,
    syncJobs,
  ];
}

typedef $$TripRecordsTableCreateCompanionBuilder =
    TripRecordsCompanion Function({
      required String id,
      required int startedAtMs,
      Value<int?> endedAtMs,
      required String status,
      Value<String?> interruptReason,
      Value<double?> distanceM,
      Value<int> lastSeq,
      Value<int> syncedSeq,
      Value<int> metaVersion,
      Value<int> syncedMetaVersion,
      Value<bool> journalDeleted,
      Value<int> rowid,
    });
typedef $$TripRecordsTableUpdateCompanionBuilder =
    TripRecordsCompanion Function({
      Value<String> id,
      Value<int> startedAtMs,
      Value<int?> endedAtMs,
      Value<String> status,
      Value<String?> interruptReason,
      Value<double?> distanceM,
      Value<int> lastSeq,
      Value<int> syncedSeq,
      Value<int> metaVersion,
      Value<int> syncedMetaVersion,
      Value<bool> journalDeleted,
      Value<int> rowid,
    });

class $$TripRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $TripRecordsTable> {
  $$TripRecordsTableFilterComposer({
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

  ColumnFilters<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAtMs => $composableBuilder(
    column: $table.endedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interruptReason => $composableBuilder(
    column: $table.interruptReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSeq => $composableBuilder(
    column: $table.lastSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedSeq => $composableBuilder(
    column: $table.syncedSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get metaVersion => $composableBuilder(
    column: $table.metaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedMetaVersion => $composableBuilder(
    column: $table.syncedMetaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get journalDeleted => $composableBuilder(
    column: $table.journalDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TripRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripRecordsTable> {
  $$TripRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAtMs => $composableBuilder(
    column: $table.endedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interruptReason => $composableBuilder(
    column: $table.interruptReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSeq => $composableBuilder(
    column: $table.lastSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedSeq => $composableBuilder(
    column: $table.syncedSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get metaVersion => $composableBuilder(
    column: $table.metaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedMetaVersion => $composableBuilder(
    column: $table.syncedMetaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get journalDeleted => $composableBuilder(
    column: $table.journalDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripRecordsTable> {
  $$TripRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endedAtMs =>
      $composableBuilder(column: $table.endedAtMs, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get interruptReason => $composableBuilder(
    column: $table.interruptReason,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<int> get lastSeq =>
      $composableBuilder(column: $table.lastSeq, builder: (column) => column);

  GeneratedColumn<int> get syncedSeq =>
      $composableBuilder(column: $table.syncedSeq, builder: (column) => column);

  GeneratedColumn<int> get metaVersion => $composableBuilder(
    column: $table.metaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncedMetaVersion => $composableBuilder(
    column: $table.syncedMetaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get journalDeleted => $composableBuilder(
    column: $table.journalDeleted,
    builder: (column) => column,
  );
}

class $$TripRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripRecordsTable,
          TripRow,
          $$TripRecordsTableFilterComposer,
          $$TripRecordsTableOrderingComposer,
          $$TripRecordsTableAnnotationComposer,
          $$TripRecordsTableCreateCompanionBuilder,
          $$TripRecordsTableUpdateCompanionBuilder,
          (TripRow, BaseReferences<_$AppDatabase, $TripRecordsTable, TripRow>),
          TripRow,
          PrefetchHooks Function()
        > {
  $$TripRecordsTableTableManager(_$AppDatabase db, $TripRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> startedAtMs = const Value.absent(),
                Value<int?> endedAtMs = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> interruptReason = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<int> lastSeq = const Value.absent(),
                Value<int> syncedSeq = const Value.absent(),
                Value<int> metaVersion = const Value.absent(),
                Value<int> syncedMetaVersion = const Value.absent(),
                Value<bool> journalDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripRecordsCompanion(
                id: id,
                startedAtMs: startedAtMs,
                endedAtMs: endedAtMs,
                status: status,
                interruptReason: interruptReason,
                distanceM: distanceM,
                lastSeq: lastSeq,
                syncedSeq: syncedSeq,
                metaVersion: metaVersion,
                syncedMetaVersion: syncedMetaVersion,
                journalDeleted: journalDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int startedAtMs,
                Value<int?> endedAtMs = const Value.absent(),
                required String status,
                Value<String?> interruptReason = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<int> lastSeq = const Value.absent(),
                Value<int> syncedSeq = const Value.absent(),
                Value<int> metaVersion = const Value.absent(),
                Value<int> syncedMetaVersion = const Value.absent(),
                Value<bool> journalDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripRecordsCompanion.insert(
                id: id,
                startedAtMs: startedAtMs,
                endedAtMs: endedAtMs,
                status: status,
                interruptReason: interruptReason,
                distanceM: distanceM,
                lastSeq: lastSeq,
                syncedSeq: syncedSeq,
                metaVersion: metaVersion,
                syncedMetaVersion: syncedMetaVersion,
                journalDeleted: journalDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TripRecordsTable, TripRow>(table),
                  BaseReferences<_$AppDatabase, $TripRecordsTable, TripRow>(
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

typedef $$TripRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripRecordsTable,
      TripRow,
      $$TripRecordsTableFilterComposer,
      $$TripRecordsTableOrderingComposer,
      $$TripRecordsTableAnnotationComposer,
      $$TripRecordsTableCreateCompanionBuilder,
      $$TripRecordsTableUpdateCompanionBuilder,
      (TripRow, BaseReferences<_$AppDatabase, $TripRecordsTable, TripRow>),
      TripRow,
      PrefetchHooks Function()
    >;
typedef $$TripPointsTableCreateCompanionBuilder = TripPointsCompanion Function({
  required String tripId,
  required int seq,
  required double lat,
  required double lng,
  required int recordedAtMs,
  Value<double?> speedMps,
  Value<double?> headingDeg,
  Value<double?> accuracyM,
  Value<int> rowid,
});
typedef $$TripPointsTableUpdateCompanionBuilder = TripPointsCompanion Function({
  Value<String> tripId,
  Value<int> seq,
  Value<double> lat,
  Value<double> lng,
  Value<int> recordedAtMs,
  Value<double?> speedMps,
  Value<double?> headingDeg,
  Value<double?> accuracyM,
  Value<int> rowid,
});

class $$TripPointsTableFilterComposer
    extends Composer<_$AppDatabase, $TripPointsTable> {
  $$TripPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAtMs => $composableBuilder(
    column: $table.recordedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TripPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripPointsTable> {
  $$TripPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAtMs => $composableBuilder(
    column: $table.recordedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripPointsTable> {
  $$TripPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<int> get recordedAtMs => $composableBuilder(
    column: $table.recordedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedMps =>
      $composableBuilder(column: $table.speedMps, builder: (column) => column);

  GeneratedColumn<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracyM =>
      $composableBuilder(column: $table.accuracyM, builder: (column) => column);
}

class $$TripPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripPointsTable,
          TripPointRow,
          $$TripPointsTableFilterComposer,
          $$TripPointsTableOrderingComposer,
          $$TripPointsTableAnnotationComposer,
          $$TripPointsTableCreateCompanionBuilder,
          $$TripPointsTableUpdateCompanionBuilder,
          (
            TripPointRow,
            BaseReferences<_$AppDatabase, $TripPointsTable, TripPointRow>,
          ),
          TripPointRow,
          PrefetchHooks Function()
        > {
  $$TripPointsTableTableManager(_$AppDatabase db, $TripPointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tripId = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<int> recordedAtMs = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> headingDeg = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripPointsCompanion(
                tripId: tripId,
                seq: seq,
                lat: lat,
                lng: lng,
                recordedAtMs: recordedAtMs,
                speedMps: speedMps,
                headingDeg: headingDeg,
                accuracyM: accuracyM,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tripId,
                required int seq,
                required double lat,
                required double lng,
                required int recordedAtMs,
                Value<double?> speedMps = const Value.absent(),
                Value<double?> headingDeg = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripPointsCompanion.insert(
                tripId: tripId,
                seq: seq,
                lat: lat,
                lng: lng,
                recordedAtMs: recordedAtMs,
                speedMps: speedMps,
                headingDeg: headingDeg,
                accuracyM: accuracyM,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TripPointsTable, TripPointRow>(table),
                  BaseReferences<_$AppDatabase, $TripPointsTable, TripPointRow>(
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

typedef $$TripPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripPointsTable,
      TripPointRow,
      $$TripPointsTableFilterComposer,
      $$TripPointsTableOrderingComposer,
      $$TripPointsTableAnnotationComposer,
      $$TripPointsTableCreateCompanionBuilder,
      $$TripPointsTableUpdateCompanionBuilder,
      (
        TripPointRow,
        BaseReferences<_$AppDatabase, $TripPointsTable, TripPointRow>,
      ),
      TripPointRow,
      PrefetchHooks Function()
    >;
typedef $$SyncJobsTableCreateCompanionBuilder = SyncJobsCompanion Function({
  required String key,
  Value<int> attempts,
  Value<int> nextAttemptAtMs,
  Value<String?> lastError,
  Value<bool> failed,
  Value<int> rowid,
});
typedef $$SyncJobsTableUpdateCompanionBuilder = SyncJobsCompanion Function({
  Value<String> key,
  Value<int> attempts,
  Value<int> nextAttemptAtMs,
  Value<String?> lastError,
  Value<bool> failed,
  Value<int> rowid,
});

class $$SyncJobsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncJobsTable> {
  $$SyncJobsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get failed => $composableBuilder(
    column: $table.failed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncJobsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncJobsTable> {
  $$SyncJobsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get failed => $composableBuilder(
    column: $table.failed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncJobsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncJobsTable> {
  $$SyncJobsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<bool> get failed =>
      $composableBuilder(column: $table.failed, builder: (column) => column);
}

class $$SyncJobsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncJobsTable,
          SyncJobRow,
          $$SyncJobsTableFilterComposer,
          $$SyncJobsTableOrderingComposer,
          $$SyncJobsTableAnnotationComposer,
          $$SyncJobsTableCreateCompanionBuilder,
          $$SyncJobsTableUpdateCompanionBuilder,
          (
            SyncJobRow,
            BaseReferences<_$AppDatabase, $SyncJobsTable, SyncJobRow>,
          ),
          SyncJobRow,
          PrefetchHooks Function()
        > {
  $$SyncJobsTableTableManager(_$AppDatabase db, $SyncJobsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncJobsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncJobsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncJobsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<int> nextAttemptAtMs = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<bool> failed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncJobsCompanion(
                key: key,
                attempts: attempts,
                nextAttemptAtMs: nextAttemptAtMs,
                lastError: lastError,
                failed: failed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                Value<int> attempts = const Value.absent(),
                Value<int> nextAttemptAtMs = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<bool> failed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncJobsCompanion.insert(
                key: key,
                attempts: attempts,
                nextAttemptAtMs: nextAttemptAtMs,
                lastError: lastError,
                failed: failed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncJobsTable, SyncJobRow>(table),
                  BaseReferences<_$AppDatabase, $SyncJobsTable, SyncJobRow>(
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

typedef $$SyncJobsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncJobsTable,
      SyncJobRow,
      $$SyncJobsTableFilterComposer,
      $$SyncJobsTableOrderingComposer,
      $$SyncJobsTableAnnotationComposer,
      $$SyncJobsTableCreateCompanionBuilder,
      $$SyncJobsTableUpdateCompanionBuilder,
      (SyncJobRow, BaseReferences<_$AppDatabase, $SyncJobsTable, SyncJobRow>),
      SyncJobRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TripRecordsTableTableManager get tripRecords =>
      $$TripRecordsTableTableManager(_db, _db.tripRecords);
  $$TripPointsTableTableManager get tripPoints =>
      $$TripPointsTableTableManager(_db, _db.tripPoints);
  $$SyncJobsTableTableManager get syncJobs =>
      $$SyncJobsTableTableManager(_db, _db.syncJobs);
}
