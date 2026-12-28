import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saldough/core/design_system/design_system.dart';
import 'package:saldough/core/presentation/widgets/clay_icons.dart';
import 'package:saldough/core/theme/theme.dart';

void main() {
  for (final (mode, theme) in [('terang', PixelTheme.light), ('gelap', PixelTheme.dark)]) {
    testWidgets('nominal minus di kartu hero memakai onHeroNegative, tema $mode', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: child!,
          ),
          home: Scaffold(
            body: DsSummaryHero(
              label: 'Uang nganggur',
              amount: -730497,
              negative: true,
              format: (value) => '$value',
              ratio: 0,
              asset: ClayIcons.coins,
              semanticLabel: 'Uang nganggur',
            ),
          ),
        ),
      );
      await tester.pump();

      final amount = find.text('-730497');
      expect(tester.widget<Text>(amount).style!.color, tester.element(amount).ds.colors.onHeroNegative);
    });
  }
}
