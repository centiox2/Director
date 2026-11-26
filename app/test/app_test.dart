import 'package:director/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Today screen renders the design data', (tester) async {
    tester.view.physicalSize = const Size(1440, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProviderScope(child: DirectorApp()));
    await tester.pumpAndSettle();

    expect(find.text('KES 128,400'), findsOneWidget);
    expect(find.text('Needs attention'), findsOneWidget);
    expect(find.text('0712 *** 904'), findsOneWidget);
    expect(find.text('All branches'), findsOneWidget);
  });

  testWidgets('navigating to another page shows its placeholder', (tester) async {
    tester.view.physicalSize = const Size(1440, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProviderScope(child: DirectorApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stock'));
    await tester.pumpAndSettle();

    expect(find.text('Built in a later slice'), findsOneWidget);
  });
}
