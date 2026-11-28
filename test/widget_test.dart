import 'package:flutter_test/flutter_test.dart';
import 'package:medistock/main.dart';

void main() {
  testWidgets('App starts on splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('DSalone MediStock'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
