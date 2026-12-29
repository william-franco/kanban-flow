import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kanban_flow/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('create a kanban task from the home screen', (tester) async {
    await app.main();
    await tester.pumpAndSettle();

    expect(find.text('Kanban Flow'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Register Task'), findsOneWidget);

    final taskTitleField = find.byType(EditableText).first;
    await tester.tap(taskTitleField);
    await tester.pumpAndSettle();
    await tester.enterText(taskTitleField, 'E2E Task');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('E2E Task'), findsOneWidget);
  });
}
