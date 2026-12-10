import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

/// Chụp ảnh / quay video bằng camera của hệ thống (`image_picker`). Lỗi plugin
/// (không có camera, bị từ chối quyền) → [Failure] như mọi lời gọi native.
///
/// **Không** nén / thu nhỏ (`imageQuality`, `maxWidth`): file là bằng chứng,
/// hash phải là hash của bản gốc.
@lazySingleton
class MediaPicker {
  MediaPicker() : _picker = ImagePicker();

  final ImagePicker _picker;

  /// Đường dẫn file tạm vừa chụp; `null` = người dùng huỷ.
  Future<Result<String?>> takePhoto() => guardNative(
    () async => (await _picker.pickImage(source: ImageSource.camera))?.path,
  );

  Future<Result<String?>> recordVideo() => guardNative(
    () async => (await _picker.pickVideo(source: ImageSource.camera))?.path,
  );
}
