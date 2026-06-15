import 'dart:io';

import 'package:path/path.dart' as p;

class AppLogger {
  final File file;

  AppLogger(String filePath) : file = File(filePath);

  factory AppLogger.inApp() {
    final filePath = p.join(Directory.current.path, 'app.log');
    return AppLogger(filePath);
  }

  void log(String message) {
    final time = DateTime.now().toIso8601String();
    file.writeAsStringSync('[$time] $message\n', mode: FileMode.append);
  }
}
