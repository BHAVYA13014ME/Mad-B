import 'package:flutter_test/flutter_test.dart';
import 'package:item_list_flutter/main.dart';

void main() {
  testWidgets('ItemListApp renders list screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ItemListApp());
    expect(find.text('ItemList Flutter'), findsOneWidget);
    expect(find.text('Mountain Adventure'), findsOneWidget);
  });
}
