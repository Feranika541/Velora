
import 'package:flutter_test/flutter_test.dart';
import 'package:velora/main.dart';

void main() {
  testWidgets('Velora app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const VeloraApp());

    expect(find.text('V E L O R A'), findsOneWidget);
    expect(find.text('Explore Books'), findsOneWidget);
  });
}
