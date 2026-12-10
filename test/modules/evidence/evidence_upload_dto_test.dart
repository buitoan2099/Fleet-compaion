import 'package:fleet_companion/modules/evidence/data/models/evidence_upload_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';

void main() {
  test('CreateUploadDto → đúng khoá body POST /uploads của mock_server', () {
    const dto = CreateUploadDto(
      incidentId: 'inc-1',
      fileName: 'a.jpg',
      size: 3,
      sha256:
          'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      mime: 'image/jpeg',
    );
    expect(dto.toJson(), {
      'incidentId': 'inc-1',
      'fileName': 'a.jpg',
      'size': 3,
      'sha256':
          'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      'mime': 'image/jpeg',
    });
  });

  test('UploadSessionDto đọc body thật của server, bỏ qua khoá thừa', () {
    // Chép nguyên response POST /uploads của mock_server.
    final dto = UploadSessionDto.fromJson({
      'uploadId': '1aa90ec7847fad4e2c7f8ca325d74001',
      'incidentId': 'smoke',
      'fileName': 'a.jpg',
      'mime': 'application/octet-stream',
      'size': 3,
      'sha256':
          'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      'offset': 0,
      'chunkSize': 1048576,
      'state': 'uploading',
    });
    expect(
      dto,
      const UploadSessionDto(
        uploadId: '1aa90ec7847fad4e2c7f8ca325d74001',
        offset: 0,
        chunkSize: 1048576,
        state: 'uploading',
      ),
    );
  });

  test('UploadSessionDto thiếu offset → CheckedFromJsonException', () {
    expect(
      () => UploadSessionDto.fromJson({
        'uploadId': 'x',
        'chunkSize': 1,
        'state': 'uploading',
      }),
      throwsA(
        isA<CheckedFromJsonException>().having((e) => e.key, 'key', 'offset'),
      ),
    );
  });

  test('IncidentUploadDto: occurredAt ISO 8601, note mặc định rỗng', () {
    final json = IncidentUploadDto(
      type: 'harshBraking',
      occurredAt: DateTime.utc(2026, 12, 10, 8, 30),
      tripId: 't-1',
      lat: 10.77,
      lng: 106.7,
    ).toJson();
    expect(json, {
      'type': 'harshBraking',
      'occurredAt': '2026-12-10T08:30:00.000Z',
      'tripId': 't-1',
      'note': '',
      'lat': 10.77,
      'lng': 106.7,
    });
    // Server kiểm bằng DateTime.tryParse.
    expect(DateTime.tryParse(json['occurredAt']! as String), isNotNull);
  });
}
