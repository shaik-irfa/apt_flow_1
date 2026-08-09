import 'package:apt_flow_1/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('APTFLOW foundation ready screen smoke test',
      (WidgetTester tester) async {
    // Build our app wrapped in ProviderScope and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: AptFlowApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify that foundation placeholder text is present.
    expect(find.text('APTFLOW Foundation Ready'), findsOneWidget);
  });
}
