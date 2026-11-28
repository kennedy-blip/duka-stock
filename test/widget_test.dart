import 'package:flutter_test/flutter_test.dart';
import 'package:duka_stock/main.dart';

void main() {
  test('stock item calculates margin and stock warnings', () {
    final item = StockItem(id: '1', name: 'Milk', sku: 'M1', buy: 45, sell: 60, qty: 4, reorder: 5);
    expect(item.margin, 15);
    expect(item.low, isTrue);
  });
}
