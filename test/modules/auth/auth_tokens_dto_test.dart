import 'package:fleet_companion/modules/auth/data/models/auth_tokens_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';

void main() {
  test('đọc đúng body POST /auth/login của mock_server (camelCase)', () {
    final dto = AuthTokensDto.fromJson({
      'accessToken': 'a',
      'refreshToken': 'r',
      'expiresIn': 300,
      'user': {'id': 'u3', 'phone': '0913216520', 'name': 'Văn Toàn'},
    });
    expect(dto.accessToken, 'a');
    expect(dto.refreshToken, 'r');
    expect(dto.expiresIn, 300);
    expect(dto.user.name, 'Văn Toàn');
  });

  test('body sai dạng → CheckedFromJsonException (Exception, có tên khoá)', () {
    expect(
      () => AuthTokensDto.fromJson({'access_token': 'a'}),
      throwsA(
        isA<CheckedFromJsonException>().having(
          (e) => e.key,
          'key',
          'accessToken',
        ),
      ),
    );
  });
}
