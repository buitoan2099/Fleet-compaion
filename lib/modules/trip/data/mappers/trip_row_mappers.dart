import 'package:drift/drift.dart';
import 'package:fleet_companion/modules/trip/data/models/trip_upload_dto.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_status.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_summary.dart';
import 'package:fleet_companion/shared/database/app_database.dart';

/// Dòng Drift ↔ entity ↔ DTO gửi server. Chỉ lớp data dùng.

extension TrackPointRowMapper on TrackPoint {
  TripPointsCompanion toCompanion(String tripId) => TripPointsCompanion.insert(
    tripId: tripId,
    seq: seq,
    lat: lat,
    lng: lng,
    recordedAtMs: recordedAt.millisecondsSinceEpoch,
    speedMps: Value(speedMps),
    headingDeg: Value(headingDeg),
    accuracyM: Value(accuracyM),
  );
}

extension TripPointRowMapper on TripPointRow {
  TrackPoint toEntity() => TrackPoint(
    seq: seq,
    lat: lat,
    lng: lng,
    recordedAt: DateTime.fromMillisecondsSinceEpoch(recordedAtMs, isUtc: true),
    speedMps: speedMps,
    headingDeg: headingDeg,
    accuracyM: accuracyM,
  );

  TrackPointUploadDto toUploadDto() => TrackPointUploadDto(
    seq: seq,
    lat: lat,
    lng: lng,
    recordedAtMs: recordedAtMs,
    speedMps: speedMps,
    headingDeg: headingDeg,
    accuracyM: accuracyM,
  );
}

extension TripRowMapper on TripRow {
  TripUploadDto toUploadDto() => TripUploadDto(
    startedAt: DateTime.fromMillisecondsSinceEpoch(startedAtMs, isUtc: true),
    endedAt: endedAtMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(endedAtMs!, isUtc: true),
    status: status,
    interruptReason: interruptReason,
    distanceM: distanceM,
    pausedMs: pausedMs,
  );

  TripSummary toSummary() => TripSummary(
    id: id,
    startedAt: DateTime.fromMillisecondsSinceEpoch(startedAtMs, isUtc: true),
    endedAt: endedAtMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(endedAtMs!, isUtc: true),
    distanceM: distanceM ?? 0,
    paused: Duration(milliseconds: pausedMs),
    interruptReason: interruptReason == null
        ? null
        : TripInterruptReason.values.asNameMap()[interruptReason] ??
              TripInterruptReason.unknown,
    pointCount: lastSeq,
    synced: syncedSeq >= lastSeq && syncedMetaVersion >= metaVersion,
  );
}

extension TrackPointDtoMapper on TrackPointUploadDto {
  TrackPoint toEntity() => TrackPoint(
    seq: seq,
    lat: lat,
    lng: lng,
    recordedAt: DateTime.fromMillisecondsSinceEpoch(recordedAtMs, isUtc: true),
    speedMps: speedMps,
    headingDeg: headingDeg,
    accuracyM: accuracyM,
  );
}
