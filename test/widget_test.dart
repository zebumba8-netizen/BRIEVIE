import 'package:flutter_test/flutter_test.dart';
import 'package:breive/main.dart';

void main() {
  testWidgets('BREIVE shows profile and categories',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CREATE MY BREIVE PROFILE'), findsOneWidget);
    expect(find.text('APPLY NOW - Jobs, Universities, Colleges, Schools'),
        findsOneWidget);
    expect(find.text('JOBS'), findsOneWidget);
    expect(find.text('UNIVERSITIES'), findsOneWidget);
    expect(find.text('COLLEGES'), findsOneWidget);
    expect(find.text('SCHOOLS'), findsOneWidget);
  });
}