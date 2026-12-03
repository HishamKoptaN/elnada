// اختبار دخان أساسي لضمان تشغيل إطار Flutter بدون الحاجة لتهيئة Firebase أو DI.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('widget smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('مرحباً'))),
    );

    expect(find.text('مرحباً'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsNothing);
  });
}
