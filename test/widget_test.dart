import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:krishi_polli/main.dart';

void main() {
  testWidgets('Shokher Polli home page renders and opens crop guide', (
    tester,
  ) async {
    await tester.pumpWidget(const ShokherPolliApp());

    expect(find.text('শখের পল্লী'), findsOneWidget);
    expect(find.text('শখ থেকে স্বাবলম্বিতা'), findsOneWidget);
    expect(find.text('From Passion to Prosperity'), findsOneWidget);
    expect(
      find.text('কৃষি, খামার, বাজার ও উদ্যোক্তা সহায়তা—সব এক অ্যাপে'),
      findsOneWidget,
    );
    await tester.dragUntilVisible(
      find.text('সেবা সমূহ'),
      find.byType(CustomScrollView),
      const Offset(0, -250),
    );
    expect(find.text('সেবা সমূহ'), findsOneWidget);

    await tester.dragUntilVisible(
      find.text('কৃষি গাইড'),
      find.byType(CustomScrollView),
      const Offset(0, -120),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('কৃষি গাইড'));
    await tester.pumpAndSettle();

    expect(find.text('ফসল খুঁজুন...'), findsOneWidget);
    expect(find.text('ধান'), findsWidgets);
    expect(find.text('বিস্তারিত দেখুন'), findsWidgets);

    await tester.tap(find.text('বিস্তারিত দেখুন').first);
    await tester.pumpAndSettle();

    expect(find.text('চাষ পদ্ধতি'), findsOneWidget);
    expect(find.text('সার ব্যবস্থাপনা'), findsOneWidget);
  });
}
