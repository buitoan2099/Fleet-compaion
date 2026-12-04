#!/usr/bin/env bash
# Các bước cần Flutter SDK / Xcode trên máy Mac. Chạy từ thư mục gốc project:
#   bash tool/setup.sh
# Chạy lại nhiều lần được: bước nào đã xong sẽ bỏ qua.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
step() { printf '\n\033[1;36m==> %s\033[0m\n' "$1"; }

command -v flutter >/dev/null || { echo "Không tìm thấy flutter trong PATH"; exit 1; }
flutter --version | head -1

# 1. Plugin native vehicle_link
if [ ! -d packages/vehicle_link ]; then
  step "Tạo plugin packages/vehicle_link (Kotlin + Swift)"
  flutter create --template=plugin --org com.demo --platforms=android,ios \
    -a kotlin -i swift --project-name vehicle_link packages/vehicle_link
fi
step "Cài thư viện cho plugin"
( cd packages/vehicle_link
  grep -q "plugin_platform_interface:" pubspec.yaml || flutter pub add plugin_platform_interface
  grep -q "pigeon:" pubspec.yaml || flutter pub add --dev pigeon
  grep -q "mocktail:" pubspec.yaml || flutter pub add --dev mocktail
)

step "Thêm play-services-location vào Gradle của plugin"
python3 - <<'PY'
import glob, re
files = glob.glob("packages/vehicle_link/android/build.gradle*")
f = files[0]; s = open(f).read()
dep = "com.google.android.gms:play-services-location:21.3.0"
if dep in s:
    print("  đã có, bỏ qua")
else:
    line = f'    implementation("{dep}")' if f.endswith(".kts") else f'    implementation "{dep}"'
    if re.search(r"^dependencies\s*\{", s, re.M):
        s = re.sub(r"^dependencies\s*\{", "dependencies {\n" + line, s, count=1, flags=re.M)
    else:
        s += "\ndependencies {\n" + line + "\n}\n"
    open(f, "w").write(s); print("  đã thêm vào", f)
PY

# 2. Server giả
if [ ! -d mock_server ]; then
  step "Tạo mock_server (Dart shelf)"
  dart create -t server-shelf mock_server
fi
( cd mock_server
  grep -q "shelf_router:" pubspec.yaml || dart pub add shelf_router
  grep -q "shelf_web_socket:" pubspec.yaml || dart pub add shelf_web_socket
)

# 3. App
step "Nối app với plugin"
grep -q "vehicle_link:" pubspec.yaml || flutter pub add vehicle_link --path=packages/vehicle_link
flutter pub get

step "Sinh code đa ngôn ngữ"
flutter gen-l10n

step "Sinh code (freezed / drift / injectable)"
dart run build_runner build --delete-conflicting-outputs

if [[ "$(uname)" == "Darwin" ]]; then
  step "pod install"
  ( cd ios && pod install --repo-update )
fi

step "Kiểm tra"
flutter analyze || true
flutter doctor

printf '\n\033[1;32mXong. Chạy app: flutter run\033[0m\n'
