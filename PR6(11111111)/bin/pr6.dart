import 'package:pr6/pr6.dart';

Future<void> main(List<String> arguments) async {
  final db = AppDatabase.inApp();
  final menu = Menu(db);
  try {
    await menu.run();
  } finally {
    db.close();
  }
}
