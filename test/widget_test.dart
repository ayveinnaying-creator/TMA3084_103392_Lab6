import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('LuxeStay Signup Page Test', (WidgetTester tester) async {
    await tester.pumpWidget(const LuxeStayApp());

    expect(find.text('LuxeStay'), findsOneWidget);

    expect(find.text('Create your account'), findsOneWidget);

    expect(find.text('Sign Up'), findsOneWidget);

    expect(find.text('Already have an account? Login'), findsOneWidget);
  });
}
