import 'package:flutter_test/flutter_test.dart';
import 'package:tymko/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TymkoApp());
    expect(find.text('Home'), findsOneWidget);
  });
}
