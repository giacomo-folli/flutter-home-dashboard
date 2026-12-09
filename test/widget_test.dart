import 'package:flutter_test/flutter_test.dart';
import 'package:inspo/main.dart';

void main() {
  testWidgets('app builds and shows devices', (WidgetTester tester) async {
    await tester.pumpWidget(const InspoApp());

    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Air con'), findsOneWidget);
  });
}
