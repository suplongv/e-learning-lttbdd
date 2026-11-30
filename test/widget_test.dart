import 'package:flutter_test/flutter_test.dart';
import 'package:chapter7_lttbdd/main.dart';

void main() {
  testWidgets('Render YummyChapter7App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const YummyChapter7App());
    expect(find.text('Yummy - Chapter 7 Demo'), findsOneWidget);
  });
}