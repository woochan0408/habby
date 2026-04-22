import 'package:flutter_test/flutter_test.dart';
import 'package:habby/app/habby_app.dart';

void main() {
  testWidgets('renders the Habby home shell', (tester) async {
    await tester.pumpWidget(const HabbyApp());

    expect(find.text('열정 0'), findsOneWidget);
    expect(find.text('오늘의 Big 3'), findsOneWidget);
    expect(find.text('하비는 기다리고 있어요'), findsOneWidget);
    expect(find.text('오늘의 습관'), findsOneWidget);
    expect(find.text('쓰레기통'), findsOneWidget);
  });
}
