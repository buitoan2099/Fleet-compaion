import 'package:fleet_companion/modules/auth/domain/entities/auth_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String phone,
    required String name,
  }) = _UserDto;

  const UserDto._();

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  factory UserDto.fromEntity(AuthUser user) =>
      UserDto(id: user.id, phone: user.phone, name: user.name);

  AuthUser toEntity() => AuthUser(id: id, phone: phone, name: name);
}
