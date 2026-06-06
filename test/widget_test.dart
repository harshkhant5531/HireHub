import 'package:flutter_test/flutter_test.dart';
import 'package:hirehub/main.dart';

void main() {
  testWidgets('HireHub app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HireHubApp());
    await tester.pump();
    // App renders without crashing
    expect(find.byType(HireHubApp), findsOneWidget);
  });
}
