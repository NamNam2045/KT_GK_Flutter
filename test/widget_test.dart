import 'package:flutter_test/flutter_test.dart';
import 'package:news_app_midterm/main.dart';

void main() {
  testWidgets('Intro screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(NewsAppMidterm());

    expect(find.text('TRANG GIỚI THIỆU'), findsOneWidget);
    expect(find.text('Hoàng Văn Nam'), findsOneWidget);
    expect(find.text('20220931'), findsOneWidget);
    expect(find.text('Vào project News App'), findsOneWidget);
  });
}
