import 'package:atlasai/main.dart';
import 'package:atlasai/sections/app_section.dart';
import 'package:atlasai/sections/how_section.dart';
import 'package:atlasai/sections/signals_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('landing page renders and navigates on a wide viewport', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AtlasApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Watch the water.'), findsOneWidget);
    expect(find.textContaining('Read the leaf.'), findsOneWidget);
    expect(find.text('Two signals, one plant.'), findsOneWidget);
    expect(find.textContaining('From soil to screen'), findsOneWidget);
    expect(find.textContaining('Ground and leaf,'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Water'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.byType(SignalsSection)).dy,
      closeTo(108, 1.5),
    );

    await tester.tap(find.byTooltip('Leaf'));
    await tester.pumpAndSettle();
    final appTop = tester.getTopLeft(find.byType(AppSection)).dy;
    expect(appTop, inInclusiveRange(40, 400));

    await tester.tap(find.byTooltip('About'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(HowSection)).dy, closeTo(108, 1.5));

    await tester.tap(find.byTooltip('Home'));
    await tester.pumpAndSettle();
    final scrollView = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView).first,
    );
    expect(scrollView.controller!.offset, closeTo(0, 0.5));
  });

  testWidgets('leaf scan preview opens, runs and closes from the hero', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AtlasApp());
    await tester.pump(const Duration(milliseconds: 300));

    await tester.ensureVisible(find.text('Leaf scan'));
    await tester.pump();
    await tester.tap(find.text('Leaf scan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Leaf scan preview'), findsOneWidget);

    await tester.tap(find.text('Run sample scan'));
    await tester.pump();
    expect(find.textContaining('Checking the sample leaf'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1800));
    expect(find.text('Scan again'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Leaf scan preview'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('landing page renders on a phone viewport', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AtlasApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Watch the water.'), findsOneWidget);
    expect(find.textContaining('Ground and leaf,'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Leaf'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(AppSection)).dy, closeTo(96, 1.5));
    expect(tester.takeException(), isNull);
  });
}
