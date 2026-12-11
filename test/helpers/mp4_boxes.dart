import 'dart:typed_data';

/// Dựng file MP4 tối thiểu cho test đọc thời lượng.

/// Hộp ISO BMFF: size (4) + type (4) + nội dung.
List<int> box(String type, List<int> body) {
  final size = ByteData(4)..setUint32(0, 8 + body.length);
  return [...size.buffer.asUint8List(), ...type.codeUnits, ...body];
}

List<int> u32(int v) => (ByteData(4)..setUint32(0, v)).buffer.asUint8List();

List<int> u64(int v) => (ByteData(8)..setUint64(0, v)).buffer.asUint8List();

List<int> mvhdV0({required int timescale, required int units}) => box('mvhd', [
  0, 0, 0, 0, // version 0 + flags
  ...u32(0), ...u32(0), // created, modified
  ...u32(timescale), ...u32(units),
  ...List.filled(80, 0), // phần còn lại của mvhd – không đọc
]);

List<int> mvhdV1({required int timescale, required int units}) => box('mvhd', [
  1,
  0,
  0,
  0,
  ...u64(0),
  ...u64(0),
  ...u32(timescale),
  ...u64(units),
  ...List.filled(80, 0),
]);
