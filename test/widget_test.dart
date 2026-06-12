// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:money_happy/main.dart';

void main() {
  testWidgets('만 원 챌린지 앱 실행 기본 테스트',
      (WidgetTester tester) async {

    await tester.pumpWidget(const MoneyHappyApp());

    expect(
      find.text('나영이의 만 원의 행복'),
      findsOneWidget,
    );

    expect(
      find.text('10000원'),
      findsOneWidget,
    );
  });
}