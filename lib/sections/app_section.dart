import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/primitives.dart';

class AppSection extends StatelessWidget {
  const AppSection({super.key, required this.onTakePhoto});

  final VoidCallback onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.paper,
      child: ContentWidth(
        builder: (context, width) {
          final t = ((width - 1000) / 640).clamp(0.0, 1.0);
          final wide = width >= 1000;
          final compactPreview = width < 600;

          final copy = _AppCopy(width: width, t: t, wide: wide);

          if (wide) {
            final rowT = ((width - 1000) / 500).clamp(0.0, 1.0);
            final rowWidth = math.min(width, 1501.0);
            final previewWidth = rowWidth >= 1500
                ? 780.0
                : math.min(780.0, rowWidth * 0.50);
            final gap = mix(56, 0, rowT);
            return Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: rowWidth,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: mix(76, 100, t)),
                          child: copy,
                        ),
                      ),
                      SizedBox(width: gap),
                      SizedBox(
                        width: previewWidth,
                        child: Padding(
                          padding: EdgeInsets.only(top: mix(40, 50, t)),
                          child: AppPreview(
                            compact: false,
                            onTakePhoto: onTakePhoto,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.only(top: compactPreview ? 64 : 80, bottom: 44),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                copy,
                const SizedBox(height: 36),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 780),
                    child: AppPreview(
                      compact: compactPreview,
                      onTakePhoto: onTakePhoto,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AppCopy extends StatelessWidget {
  const _AppCopy({
    required this.width,
    required this.t,
    required this.wide,
  });

  final double width;
  final double t;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final mobile = width < 600;
    final headingSize = wide ? mix(40, 52, t) : (mobile ? 38.0 : 44.0);
    final copySize = wide ? mix(17, 19, t) : (mobile ? 17.0 : 18.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'THE APP',
          style: interStyle(
            size: mobile ? 12.5 : 13.5,
            color: AppColors.leaf,
            weight: FontWeight.w600,
            height: 1.4,
            letterSpacing: mobile ? 1.5 : 2,
          ),
        ),
        const SizedBox(height: 13),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'Ground and leaf,\nside by side.',
              style: soraStyle(
                size: headingSize,
                height: 1.12,
                letterSpacing: wide ? mix(-0.9, -1.2, t) : -0.9,
              ),
            ),
          ),
        ),
        SizedBox(height: wide ? mix(20, 27, t) : 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'One calm screen: the water level from your sensor, and a leaf scan '
            'whenever you want a second opinion.',
            style: interStyle(
              size: copySize,
              color: AppColors.copy,
              height: 1.6,
            ),
          ),
        ),
        SizedBox(height: wide ? mix(26, 32, t) : 28),
        const _CheckLine('Water level at a glance'),
        const SizedBox(height: 18),
        const _CheckLine('Photo check when you need it'),
        const SizedBox(height: 18),
        const _CheckLine('A simple result, not a wall of data'),
        SizedBox(height: wide ? mix(28, 38, t) : 30),
        Text(
          'A screening aid — not a final diagnosis.',
          style: interStyle(
            size: 14.5,
            color: AppColors.copyMuted,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _CheckLine extends StatelessWidget {
  const _CheckLine(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.tile,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.check_rounded,
            size: 16,
            color: AppColors.leaf,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(top: 0.5),
            child: Text(
              label,
              style: interStyle(
                size: 17,
                color: AppColors.inkSoft,
                weight: FontWeight.w500,
                height: 1.45,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
