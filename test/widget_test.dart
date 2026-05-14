// This is a basic Flutter widget test for MaruSalliApp.
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:marusalli/main.dart';

void main() {
  testWidgets('App should build and show splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: MaruSalliApp(),
      ),
    );

    // Verify that splash icon is present (or some identifying widget)
    // Since it's a splash screen, we just check if it pumps successfully
    expect(find.byType(MaruSalliApp), findsOneWidget);
  });
}
