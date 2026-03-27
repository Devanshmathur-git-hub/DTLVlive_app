import 'package:flutter_test/flutter_test.dart';

import 'package:dtlv_app/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DTLVApp());
    expect(find.text('Dashboard'), findsOneWidget);
  });
}




