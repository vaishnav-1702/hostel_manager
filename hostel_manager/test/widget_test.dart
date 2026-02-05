import 'package:flutter_test/flutter_test.dart';
import 'package:hostel_manager/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HostelManagerApp());

    // Verify that our title is present.
    expect(find.text('Hostel Manager'), findsOneWidget);
    
    // Verify that 'Get Started' button is present.
    expect(find.text('Get Started'), findsOneWidget);
  });
}
