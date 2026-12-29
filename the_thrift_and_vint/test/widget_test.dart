import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:the_thrift_and_vint/pages/dashboard_page.dart';

void main() {
  testWidgets('dashboard bottom navigation switches tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DashboardPage()),
    );

    expect(find.text('The Thrift & Vint'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Browse'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Browse'));
    await tester.pump();

    expect(find.text('Browse the circle'), findsOneWidget);
  });
}
