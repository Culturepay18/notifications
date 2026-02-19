import 'package:flutter_test/flutter_test.dart';

import 'package:notification/main.dart';

void main() {
  testWidgets('Notification home renders all required actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NotificationDemoApp());

    expect(find.text('Notification Demo'), findsOneWidget);
    expect(find.text('Immediate Notification'), findsOneWidget);
    expect(find.text('Scheduled Notification'), findsOneWidget);
    expect(find.text('Repeating Notification'), findsOneWidget);
    expect(find.text('Big Text Notification'), findsOneWidget);
  });
}
