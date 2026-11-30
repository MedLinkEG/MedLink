import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medlink/shared/widgets/app_bottom_nav_bar.dart';

void main() {
  Future<void> pumpBar(
    WidgetTester tester, {
    ValueChanged<int>? onTabTap,
    VoidCallback? onSellTap,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: 0,
            onTabTap: onTabTap ?? (_) {},
            onSellTap: onSellTap ?? () {},
          ),
        ),
      ),
    );
  }

  testWidgets('shows the four tabs and the Sell caption', (tester) async {
    await pumpBar(tester);

    for (final label in ['Home', 'Chats', 'AI', 'Account', 'Sell']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('reports the index of the tapped tab', (tester) async {
    final tapped = <int>[];
    await pumpBar(tester, onTabTap: tapped.add);

    await tester.tap(find.text('Home'));
    await tester.tap(find.text('Chats'));
    await tester.tap(find.text('AI'));
    await tester.tap(find.text('Account'));

    expect(tapped, [0, 1, 2, 3]);
  });

  testWidgets('the Sell button and caption report a sell tap', (tester) async {
    var sellTaps = 0;
    await pumpBar(tester, onSellTap: () => sellTaps++);

    await tester.tap(find.byTooltip('Sell'));
    await tester.tap(find.text('Sell'));

    expect(sellTaps, 2);
  });

  testWidgets('fits a small screen', (tester) async {
    tester.view
      ..physicalSize = const Size(640, 1280)
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await pumpBar(tester);

    expect(tester.takeException(), isNull);
  });
}
