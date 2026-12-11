import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vehicle_link/vehicle_link.dart';

/// App demo cho plugin `vehicle_link`.
///
/// Mục đích: chạy plugin độc lập (không cần app chính, không DI/Bloc) để
/// kiểm tra từng hàm Pigeon trên Android + iOS:
/// - Dart → native: connect / disconnect / getVehicleInfo / readTelemetry
/// - native → Dart: onConnectionChanged (FlutterApi)
/// - lỗi native → PlatformException (NOT_CONNECTED, NOT_SUPPORTED)
void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'vehicle_link example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const VehicleDemoPage(),
    );
  }
}

class VehicleDemoPage extends StatefulWidget {
  const VehicleDemoPage({super.key});

  @override
  State<VehicleDemoPage> createState() => _VehicleDemoPageState();
}

class _VehicleDemoPageState extends State<VehicleDemoPage> {
  final _client = VehicleLinkClient();
  StreamSubscription<ConnectionEvent>? _connectionSub;
  Timer? _poller;

  DrivingScenario _scenario = DrivingScenario.city;
  bool _connected = false;
  bool _busy = false;
  VehicleInfo? _info;
  TelemetrySnapshot? _telemetry;
  String? _error;
  final List<String> _log = [];

  @override
  void initState() {
    super.initState();
    // native → Dart: Kotlin/Swift gọi onConnectionChanged
    _connectionSub = _client.connectionChanges.listen((e) {
      _addLog(
        '⬆ onConnectionChanged(connected: ${e.connected}, reason: ${e.reason})',
      );
      setState(() => _connected = e.connected);
    });
  }

  @override
  void dispose() {
    _poller?.cancel();
    _connectionSub?.cancel();
    _client.dispose();
    super.dispose();
  }

  // ---------- Hành động ----------

  Future<void> _connect() => _run('connect($_scenario)', () async {
    await _client.connect(scenario: _scenario);
    _info = await _client.getVehicleInfo();
    _startPolling();
  });

  Future<void> _disconnect() => _run('disconnect()', () async {
    _poller?.cancel();
    await _client.disconnect();
    _info = null;
    _telemetry = null;
  });

  /// Gọi khi chưa kết nối → native ném NOT_CONNECTED.
  Future<void> _readOnce() => _run('readTelemetry()', () async {
    _telemetry = await _client.readTelemetry();
  });

  /// Native chưa hỗ trợ BLE → ném NOT_SUPPORTED.
  Future<void> _connectBle() =>
      _run('connect(ble)', () => _client.connect(source: SourceType.ble));

  /// Bản tạm: hỏi native mỗi giây. Bước sau thay bằng EventChannel (native tự đẩy).
  void _startPolling() {
    _poller?.cancel();
    _poller = Timer.periodic(const Duration(seconds: 1), (_) async {
      try {
        final t = await _client.readTelemetry();
        if (mounted) setState(() => _telemetry = t);
      } on PlatformException catch (e) {
        _poller?.cancel();
        _addLog('readTelemetry lỗi → ${e.code}');
      }
    });
  }

  /// Chạy một lời gọi native: bật loading, đo thời gian, bắt PlatformException.
  Future<void> _run(String name, Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final sw = Stopwatch()..start();
    try {
      await action();
      _addLog('⬇ $name OK (${sw.elapsedMilliseconds} ms)');
    } on PlatformException catch (e) {
      _error = '${e.code}: ${e.message}';
      _addLog('⬇ $name lỗi → PlatformException(${e.code})');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _addLog(String message) {
    if (!mounted) return;
    final time = DateTime.now().toIso8601String().substring(11, 19);
    setState(() => _log.insert(0, '$time  $message'));
  }

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('vehicle_link'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: Icon(
                _connected ? Icons.link : Icons.link_off,
                size: 18,
                color: _connected ? Colors.green : scheme.outline,
              ),
              label: Text(_connected ? 'Đã kết nối' : 'Chưa kết nối'),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionTitle('Kịch bản'),
          SegmentedButton<DrivingScenario>(
            segments: const [
              ButtonSegment(value: DrivingScenario.city, label: Text('City')),
              ButtonSegment(
                value: DrivingScenario.highway,
                label: Text('Highway'),
              ),
              ButtonSegment(
                value: DrivingScenario.incident,
                label: Text('Incident'),
              ),
            ],
            selected: {_scenario},
            onSelectionChanged: _connected
                ? null // đổi kịch bản phải ngắt kết nối trước
                : (s) => setState(() => _scenario = s.first),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: !_connected && !_busy ? _connect : null,
                icon: const Icon(Icons.power),
                label: const Text('Kết nối'),
              ),
              OutlinedButton.icon(
                onPressed: _connected && !_busy ? _disconnect : null,
                icon: const Icon(Icons.power_off),
                label: const Text('Ngắt'),
              ),
              TextButton(
                onPressed: _busy ? null : _readOnce,
                child: const Text('Đọc 1 lần'),
              ),
              TextButton(
                onPressed: _busy ? null : _connectBle,
                child: const Text('Thử BLE'),
              ),
            ],
          ),
          if (_busy) const LinearProgressIndicator(),
          if (_error != null)
            Card(
              color: scheme.errorContainer,
              child: ListTile(
                leading: Icon(
                  Icons.error_outline,
                  color: scheme.onErrorContainer,
                ),
                title: Text(
                  _error!,
                  style: TextStyle(color: scheme.onErrorContainer),
                ),
              ),
            ),
          if (_info != null) ...[
            const _SectionTitle('Thông tin xe – getVehicleInfo()'),
            Card(
              child: Column(
                children: [
                  _InfoRow('VIN', _info!.vin),
                  _InfoRow('Model', _info!.model),
                  _InfoRow('Biển số', _info!.plate),
                  _InfoRow(
                    'Bình xăng',
                    '${_info!.fuelCapacityL.toStringAsFixed(0)} L',
                  ),
                ],
              ),
            ),
          ],
          if (_telemetry != null) ...[
            const _SectionTitle('Số liệu – readTelemetry() mỗi 1 giây'),
            _TelemetryGrid(_telemetry!),
          ],
          const _SectionTitle(
            'Nhật ký (⬇ Dart gọi native · ⬆ native gọi Dart)',
          ),
          if (_log.isEmpty)
            Text(
              'Chưa có lời gọi nào.',
              style: TextStyle(color: scheme.outline),
            )
          else
            ..._log
                .take(30)
                .map(
                  (l) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      l,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class _TelemetryGrid extends StatelessWidget {
  const _TelemetryGrid(this.t);

  final TelemetrySnapshot t;

  @override
  Widget build(BuildContext context) {
    final metrics = [
      // null = xe không hỗ trợ PID / chưa đọc được.
      ('Tốc độ', t.speedKmh?.toStringAsFixed(1) ?? '–', 'km/h'),
      ('Vòng tua', t.rpm?.toString() ?? '–', 'rpm'),
      ('Nhiên liệu', t.fuelPercent?.toStringAsFixed(1) ?? '–', '%'),
      ('Nước làm mát', t.coolantC?.toStringAsFixed(1) ?? '–', '°C'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 2.2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: [
            for (final (label, value, unit) in metrics)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        label,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Text(
                        '$value $unit',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: t.dtcCodes.isEmpty
              ? [const Chip(label: Text('Không có mã lỗi'))]
              : [
                  for (final code in t.dtcCodes)
                    Chip(
                      avatar: const Icon(
                        Icons.warning_amber,
                        color: Colors.orange,
                      ),
                      label: Text(code),
                    ),
                ],
        ),
        Text(
          'timestamp: ${DateTime.fromMillisecondsSinceEpoch(t.timestampMs)}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(dense: true, title: Text(label), trailing: Text(value));
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}
