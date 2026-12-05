/// API công khai của module `auth` – nơi khác (features, module khác)
/// **chỉ** import file này. `data/` là nội bộ, chỉ `app/` được dùng.
library;

export 'package:fleet_companion/modules/auth/domain/entities/auth_session.dart';
export 'package:fleet_companion/modules/auth/domain/entities/auth_user.dart';
export 'package:fleet_companion/modules/auth/domain/entities/biometric_kind.dart';
export 'package:fleet_companion/modules/auth/domain/repositories/auth_repository.dart';
