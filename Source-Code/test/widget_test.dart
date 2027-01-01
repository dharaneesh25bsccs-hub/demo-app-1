import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindful_minutes/app.dart';
import 'package:mindful_minutes/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<StorageService> createMockStorage() async {
    SharedPreferences.setMockInitialValues({});
    return StorageService.create();
  }

  Future<void> pumpPastSplash(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();
  }

  testWidgets('Splash screen fades in and navigates to bottom navigation shell', (
    WidgetTester tester,
  ) async {
    final storageService = await createMockStorage();

    await tester.pumpWidget(
      MindfulMinutesApp(storageService: storageService),
    );

    // Splash branding is shown immediately on launch
    expect(find.text('MindfulMinutes'), findsOneWidget);
    expect(find.text('Pause. Breathe. Be present.'), findsOneWidget);
    expect(find.byIcon(Icons.self_improvement_rounded), findsOneWidget);

    await pumpPastSplash(tester);

    // After splash delay, HomeShell tabs appear
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Reminders'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Progress and Reminders tabs render working screens', (
    WidgetTester tester,
  ) async {
    final storageService = await createMockStorage();

    await tester.pumpWidget(
      MindfulMinutesApp(storageService: storageService),
    );
    await pumpPastSplash(tester);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text("Today's Goal"), findsOneWidget);
    expect(find.text('No sessions logged yet'), findsOneWidget);

    await tester.tap(find.text('Reminders'));
    await tester.pumpAndSettle();
    expect(find.text('No reminders yet'), findsOneWidget);

    await tester.tap(find.text('Add Reminder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Morning Breathing'), findsOneWidget);
    expect(storageService.loadReminders().length, 1);
  });

  testWidgets('Theme mode switches between Light, Dark, and System', (
    WidgetTester tester,
  ) async {
    final storageService = await createMockStorage();

    await tester.pumpWidget(
      MindfulMinutesApp(storageService: storageService),
    );
    await pumpPastSplash(tester);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);

    MaterialApp app() => tester.widget<MaterialApp>(find.byType(MaterialApp));

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(app().themeMode, ThemeMode.dark);
    expect(storageService.loadPreferences().themeMode, ThemeMode.dark);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(app().themeMode, ThemeMode.light);
    expect(storageService.loadPreferences().themeMode, ThemeMode.light);

    await tester.tap(find.text('System'));
    await tester.pumpAndSettle();
    expect(app().themeMode, ThemeMode.system);
    expect(storageService.loadPreferences().themeMode, ThemeMode.system);
  });
}
