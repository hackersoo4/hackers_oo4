import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infodesk/features/main/home/home_page.dart';

void main() {
  testWidgets('home grid shows six working sections', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 1000));
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Imtihon biletlari yangi va eski'), findsOneWidget);
    expect(find.text('Imtihon - 20 talik (Real)'), findsOneWidget);
    expect(find.text('Tasodifiy test savollar - 10 talik'), findsOneWidget);
    expect(find.text('Barcha imtihon savollari'), findsOneWidget);
    expect(find.text('Saqlab olingan savollar'), findsOneWidget);
    expect(find.text('Imtihonga tezkor tayyorlov'), findsOneWidget);
  });
}
