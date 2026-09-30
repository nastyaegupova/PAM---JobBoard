import 'package:flutter_test/flutter_test.dart';

import 'package:pam1/main.dart';

void main() {
  testWidgets('JobBoard app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const JobBoardApp());

    expect(find.text('JobBoard'), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Register'), findsWidgets);
  });
}
