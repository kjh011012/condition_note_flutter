import 'package:condition_note_flutter/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders onboarding splash first', (WidgetTester tester) async {
    await tester.pumpWidget(const ConditionNoteApp(initialRoute: '/onboarding'));
    expect(find.text('컨디션노트'), findsOneWidget);
  });
}
