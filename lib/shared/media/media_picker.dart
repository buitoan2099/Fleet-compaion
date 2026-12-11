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

  /// Chọn nhiều ảnh / video có sẵn trong thư viện (Photo Picker của hệ
  /// thống: không cần quyền đọc bộ nhớ). Rỗng = người dùng huỷ.
  ///
  /// Không đặt `imageQuality` / `maxWidth` → nhận bản gốc như khi chụp.
  /// [limit] (≥ 1): số file tối đa được chọn – hệ thống tự chặn khi chọn.
  Future<Result<List<PickedMedia>>> pickFromLibrary({int? limit}) =>
      guardNative(() async {
        final files = await _picker.pickMultipleMedia(limit: limit);
        return [
          for (final f in files)
            PickedMedia(
              path: f.path,
              isVideo: _isVideo(f),
              bytes: await f.length(),
            ),
        ];
      });

  /// `mimeType` có thể `null` (tuỳ nền tảng) → đoán theo đuôi file.
  static bool _isVideo(XFile f) {
    final mime = f.mimeType;
    if (mime != null) return mime.startsWith('video/');
    final name = f.path.toLowerCase();
    return _videoExtensions.any(name.endsWith);
  }

  static const _videoExtensions = [
    '.mp4',
    '.mov',
    '.m4v',
    '.3gp',
    '.webm',
    '.mkv',
  ];
}

/// Một file chọn từ thư viện (file tạm do hệ thống cấp).
class PickedMedia {
  const PickedMedia({
    required this.path,
    required this.isVideo,
    required this.bytes,
  });

  final String path;
  final bool isVideo;
  final int bytes;
}
