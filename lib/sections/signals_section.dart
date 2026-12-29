import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/primitives.dart';

class SignalsSection extends StatelessWidget {
  const SignalsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.paper,
      child: ContentWidth(
        builder: (context, width) {
          final t = ((width - 1000) / 640).clamp(0.0, 1.0);
          final twoColumnCards = width >= 940;
          final headerRow = width >= 1100;
          final compact = width < 640;

          final headingSize = width >= 1000
              ? mix(44, 54, t)
              : (width < 480 ? 38.0 : 44.0);
          final eyebrowSize = compact ? 12.5 : 13.5;

          final left = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WHAT IT DOES',
                style: interStyle(
                  size: eyebrowSize,
                  color: AppColors.leaf,
                  weight: FontWeight.w600,
                  height: 1.4,
                  letterSpacing: compact ? 1.5 : 1.8,
                ),
              ),
              const SizedBox(height: 13),
              SizedBox(
                width: double.infinity,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Two signals, one plant.',
                    style: soraStyle(
                      size: headingSize,
                      height: 1.15,
                      letterSpacing: width >= 1000 ? mix(-1.1, -1.4, t) : -1.1,
                    ),
                  ),
                ),
              ),
            ],
          );

          final aside = Text(
            'Enough to know what to do next — nothing more.',
            textAlign: headerRow ? TextAlign.right : TextAlign.left,
            style: interStyle(
              size: compact ? 15.5 : 17,
              color: AppColors.copyMuted,
              height: 1.5,
            ),
          );

          final header = headerRow
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 40),
                    SizedBox(
                      width: 420,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 23),
                        child: aside,
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    left,
                    const SizedBox(height: 14),
                    aside,
                  ],
                );

          final waterCard = const _SignalCard(
            illustration: SignalIllustration(),
            title: 'Water level, sensed in the soil',
            copy:
                'A small sensor sits in the ground and reports how much water '
                'is there, so watering stops being a guess.',
            meta: 'IoT sensor',
          );

          final leafCard = const _SignalCard(
            illustration: LeafArtworkFrame(),
            title: 'Leaf health, checked by photo',
            copy:
                'Take a picture of a leaf. The model compares it with what it '
                'has learned about crop diseases and gives a plain answer.',
            meta: 'Phone camera + AI model',
          );

          final cards = twoColumnCards
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: waterCard),
                    const SizedBox(width: 28),
                    Expanded(child: leafCard),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    waterCard,
                    const SizedBox(height: 24),
                    leafCard,
                  ],
                );

          return Padding(
            padding: EdgeInsets.only(top: compact ? 40 : 20, bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                header,
                SizedBox(height: twoColumnCards ? 45 : 28),
                cards,
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SignalCard extends StatelessWidget {
  const _SignalCard({
    required this.illustration,
    required this.title,
    required this.copy,
    required this.meta,
  });

  final Widget illustration;
  final String title;
  final String copy;
  final String meta;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final compact = w < 520;
        final inset = compact ? 16.0 : 28.0;
        final textInset = compact ? 20.0 : 40.0;

        return DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.panel,
            borderRadius: BorderRadius.circular(compact ? 26 : 30),
            border: Border.all(color: AppColors.panelBorder, width: 1),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: inset, bottom: compact ? 22 : 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: inset),
                  child: illustration,
                ),
                SizedBox(height: compact ? 32 : 62),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: textInset),
                  child: SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        title,
                        style: soraStyle(
                          size: compact ? 25 : 30,
                          height: 1.2,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: compact ? 12 : 14),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: textInset),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Text(
                      copy,
                      style: interStyle(
                        size: compact ? 16 : 18,
                        color: AppColors.copy,
                        height: 1.58,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: compact ? 24 : 32),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: textInset),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 38),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.meta,
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: Text(
                      meta,
                      style: interStyle(
                        size: 14,
                        color: AppColors.leaf,
                        weight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
