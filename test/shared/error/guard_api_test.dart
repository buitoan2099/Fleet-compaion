import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/auth/data/models/auth_tokens_dto.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('body sai dạng → Err(UnknownFailure), không ném lên Cubit', () async {
    final result = await guardApi(
      () async => AuthTokensDto.fromJson({'access_token': 'a'}),
    );
    expect(result, isA<Err<AuthTokensDto>>());
    expect(result.failureOrNull, isA<UnknownFailure>());
  });

  test('JSON hỏng (FormatException) → Err(UnknownFailure)', () async {
    final result = await guardApi<int>(() async => int.parse('x'));
    expect(result.failureOrNull, isA<UnknownFailure>());
  });
}
