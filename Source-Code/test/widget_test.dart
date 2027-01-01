import 'package:flutter_test/flutter_test.dart';
import 'package:mindful_minutes/app.dart';
import 'package:mindful_minutes/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('MindfulMinutes renders bottom navigation shell', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = await StorageService.create();

    await tester.pumpWidget(
      MindfulMinutesApp(storageService: storageService),
    );

    expect(find.text('MindfulMinutes'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Timer'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No sessions yet'), findsOneWidget);
  });
}
