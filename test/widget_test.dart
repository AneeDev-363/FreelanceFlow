import 'package:flutter_test/flutter_test.dart';
import 'package:freelance_flow/main.dart';

void main() {
  testWidgets('FreelanceFlow app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const FreelanceFlowApp());
    await tester.pump();

    expect(find.byType(FreelanceFlowApp), findsOneWidget);
  });
}