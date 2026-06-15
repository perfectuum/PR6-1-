import '../database.dart';

class SalesReport {
  final AppDatabase database;

  SalesReport(this.database);

  Future<String> build() async {
    await Future<void>.delayed(Duration.zero);

    final rows = database.connection.select('''
      SELECT
        COUNT(s.id) AS salesCount,
        COALESCE(SUM(s.quantity), 0) AS itemsCount,
        COALESCE(SUM(s.quantity * j.price), 0) AS revenue
      FROM sales s
      JOIN jewelry j ON j.id = s.jewelryId
    ''');
    final row = rows.first;

    final salesCount = _asInt(row['salesCount']);
    final itemsCount = _asInt(row['itemsCount']);
    final revenue = _asDouble(row['revenue']);

    return '''
Асинхронный отчет по продажам
Количество продаж: $salesCount
Продано украшений: $itemsCount
Выручка: ${revenue.toStringAsFixed(2)} руб.''';
  }

  int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    return 0;
  }
}
