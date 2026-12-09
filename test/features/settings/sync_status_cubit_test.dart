import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/settings/bloc/sync_status_cubit.dart';
import 'package:fleet_companion/modules/sync/sync.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSync extends Mock implements SyncRepository;

void main() {
  late _MockSync sync;
  late StreamController<SyncStatus> statuses;

  setUp(() {
    sync = _MockSync();
    statuses = StreamController.broadcast();
    when(() => sync.watchStatus()).thenAnswer((_) => statuses.stream);
    when(() => sync.syncNow(force: any(named: 'force')))
        .thenAnswer((_) async {});
    when(() => sync.retryFailed()).thenAnswer((_) async {});
  });

  tearDown(() => statuses.close());

  blocTest<SyncStatusCubit, SyncStatus>(
    'phát lại trạng thái từ repository',
    build: () => SyncStatusCubit(sync),
    act: (_) {
      statuses
        ..add(const SyncStatus(pending: 2, running: true))
        ..add(const SyncStatus(pending: 2));
    },
    expect: () => const [
      SyncStatus(pending: 2, running: true),
      SyncStatus(pending: 2),
    ],
  );

  blocTest<SyncStatusCubit, SyncStatus>(
    '"Đồng bộ ngay" bỏ qua thời gian chờ (force)',
    build: () => SyncStatusCubit(sync),
    act: (cubit) => cubit.syncNow(),
    verify: (_) => verify(() => sync.syncNow(force: true)).called(1),
  );

  blocTest<SyncStatusCubit, SyncStatus>(
    '"Thử lại" gọi retryFailed',
    build: () => SyncStatusCubit(sync),
    act: (cubit) => cubit.retryFailed(),
    verify: (_) => verify(() => sync.retryFailed()).called(1),
  );
}
