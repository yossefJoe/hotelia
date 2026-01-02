import 'dart:io';

void main() {
  final assetsDir = Directory('assets');
  final outputFile = File('lib/core/resources/assets_manager.dart');

  if (!assetsDir.existsSync()) {
    print('❌ مجلد assets غير موجود');
    return;
  }

  final buffer = StringBuffer();
  buffer.writeln('// 🧩 هذا الملف تم توليده تلقائيًا. لا تعدل عليه يدويًا!\n');
  buffer.writeln('class AppImages {');

  // قراءة كل الملفات داخل مجلد assets بشكل هرمي
  final allFiles =
      assetsDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => _isImage(file))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  // تجميع الملفات حسب المجلد الأب المباشر
  final Map<String, List<File>> grouped = {};
  for (final file in allFiles) {
    final parts = file.path.split(Platform.pathSeparator);
    if (parts.length < 2) continue;
    final folder = parts.length > 2 ? parts[1] : 'root';
    grouped.putIfAbsent(folder, () => []).add(file);
  }

  for (final entry in grouped.entries) {
    final folder = entry.key;
    final files = entry.value;

    buffer.writeln('\n  // =============================');
    buffer.writeln('  // $folder');
    buffer.writeln('  // =============================');
    final pathVar = '_${folder}Path';
    buffer.writeln('  static const String $pathVar = "assets/$folder";\n');

    final seenNames = <String>{};

    for (final file in files) {
      final variableName = _getVariableName(file);
      if (seenNames.contains(variableName)) continue;
      seenNames.add(variableName);

      final fileName = file.uri.pathSegments.last;
      buffer.writeln(
        '  static const String $variableName = "\$$pathVar/$fileName";',
      );
    }
  }

  buffer.writeln('\n}');
  outputFile.writeAsStringSync(buffer.toString());
  print('✅ تم إنشاء ${outputFile.path} بنجاح!');
}

bool _isImage(File file) {
  final ext = file.path.split('.').last.toLowerCase();
  return ['png', 'jpg', 'jpeg', 'svg', 'webp'].contains(ext);
}

String _getVariableName(File file) {
  var name = file.uri.pathSegments.last.split('.').first;
  name = name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
  return name;
}
