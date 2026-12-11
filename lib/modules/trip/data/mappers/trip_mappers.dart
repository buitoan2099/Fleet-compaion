import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_settings.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_status.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Kiểu của plugin (Pigeon) ↔ entity domain. Chỉ lớp data dùng.

extension TrackPointMapper on link.TrackPoint {
  TrackPoint toEntity() => TrackPoint(
    seq: seq,
    lat: lat,
    lng: lng,
    speedMps: speedMps,
    headingDeg: headingDeg,
    accuracyM: accuracyM,
    recordedAt: DateTime.fromMillisecondsSinceEpoch(timestampMs, isUtc: true),
  );
}

extension TripStatusMapper on link.TripStatus {
  TripStatus toEntity() {
    final startedAt = DateTime.fromMillisecondsSinceEpoch(
      startedAtMs,
      isUtc: true,
    );
    final paused = Duration(milliseconds: pausedMs);
    final stoppedMs = interruptedAtMs;
    return switch (state) {
      link.TripState.recording => TripStatus.recording(
        id: tripId,
        startedAt: startedAt,
        lastSeq: lastSeq,
        paused: paused,
      ),
      link.TripState.interrupted => TripStatus.interrupted(
        id: tripId,
        startedAt: startedAt,
        lastSeq: lastSeq,
        reason: _reason(reason),
        paused: paused,
        interruptedAt: stoppedMs == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(stoppedMs, isUtc: true),
      ),
    };
  }

  static TripInterruptReason _reason(String? raw) => switch (raw) {
    'permission' => TripInterruptReason.permission,
    'killed' => TripInterruptReason.killed,
    'terminated' => TripInterruptReason.terminated,
    'error' => TripInterruptReason.error,
    _ => TripInterruptReason.unknown,
  };
}

extension TripSettingsMapper on TripSettings {
  link.TripConfig toLink() => link.TripConfig(
    intervalMs: interval.inMilliseconds,
    distanceFilterM: distanceFilterM,
    notificationTitle: notificationTitle,
    notificationText: notificationText,
    stopLabel: stopLabel,
    interruptedTitle: interruptedTitle,
    interruptedText: interruptedText,
  );
}
