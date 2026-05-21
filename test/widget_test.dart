import 'package:flutter_test/flutter_test.dart';
import 'package:memory_matching_game/main.dart';

void main() {
  testWidgets('App should render without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MemoryMatchApp());
    expect(find.text('Memory Match'), findsWidgets);
  });
}
