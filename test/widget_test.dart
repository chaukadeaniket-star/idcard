import 'package:flutter_test/flutter_test.dart';

import 'package:idcard/main.dart';

void main() {
  testWidgets('ID card app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const IDCardApp());

    expect(find.text('College ID Card'), findsOneWidget);
    expect(find.text('CHAUKADE ANIKET'), findsOneWidget);
  });
}
