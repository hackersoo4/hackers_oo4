import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infodesk/features/main/home/home_page.dart';

void main() {
  testWidgets('home grid shows six working sections', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 1000));
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Biletlar'), findsOneWidget);
    expect(find.text('Real imtihon'), findsOneWidget);
    expect(find.text('Tasodifiy test'), findsOneWidget);
    expect(find.text('Barcha savollar'), findsOneWidget);
    expect(find.text('Saqlanganlar'), findsOneWidget);
    expect(find.text('Tez tayyorlov'), findsOneWidget);
  });
}
