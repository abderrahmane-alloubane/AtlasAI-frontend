import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/primitives.dart';

class HowSection extends StatelessWidget {
  const HowSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: ContentWidth(
        builder: (context, width) {
          final t = ((width - 1000) / 640).clamp(0.0, 1.0);
          final mobile = width < 600;
          final compact = width < 840;
          final threeColumns = width >= 840;
          final pad = width >= 1000 ? 80.0 : (width >= 640 ? 48.0 : 24.0);
          final topPad = width >= 1000 ? 62.0 : 40.0;
          final bottomPad = width >= 1000 ? 80.0 : 40.0;
          final headingSize = width >= 1000
              ? mix(40, 52, t)
              : (mobile ? 32.0 : 38.0);

          final steps = <Widget>[
            _Step(
              icon: Icons.water_drop_outlined,
              label: 'STEP 01',
              title: 'Sense',
              body:
                  'A small sensor sits in the soil and shares the water level '
                  'as it changes.',
              mobile: mobile,
            ),
            _Step(
              icon: Icons.center_focus_weak_rounded,
              label: 'STEP 02',
              title: 'Scan',
              body:
                  'If a leaf looks off, take a photo with your phone. It only '
                  'takes a second.',
              mobile: mobile,
            ),
            _Step(
              icon: Icons.add_rounded,
              label: 'STEP 03',
              title: 'See',
              body:
                  'The photo is checked by a model trained on crop diseases, '
                  'and you get a plain reading.',
              mobile: mobile,
            ),
          ];

          final stepsLayout = threeColumns
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: steps[0]),
                    SizedBox(width: width >= 1200 ? 56 : 32),
                    Expanded(child: steps[1]),
                    SizedBox(width: width >= 1200 ? 56 : 32),
                    Expanded(child: steps[2]),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    steps[0],
                    const SizedBox(height: 36),
                    steps[1],
                    const SizedBox(height: 36),
                    steps[2],
                  ],
                );

          return ClipRRect(
            borderRadius: BorderRadius.circular(mobile ? 32 : 40),
            child: ColoredBox(
              color: AppColors.ink,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: LayoutBuilder(
                      builder: (context, box) {
                        final compactRings = width < 840;
                        return CustomPaint(
                          painter: RingsPainter(
                            color: AppColors.inkRing,
                            clusters: [
                              if (compactRings)
                                RingCluster(
                                  center: Offset(width + 10, box.maxHeight * 0.62),
                                  radii: const [180, 128, 82],
                                )
                              else
                                RingCluster(
                                  center: Offset(width - 100, 280),
                                  radii: const [280, 200, 128],
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(pad, topPad, pad, bottomPad),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HOW IT WORKS',
                          style: interStyle(
                            size: mobile ? 12.5 : 13.5,
                            color: AppColors.mintText,
                            weight: FontWeight.w600,
                            height: 1.4,
                            letterSpacing: mobile ? 1.4 : 2,
                          ),
                        ),
                        const SizedBox(height: 13),
                        Text(
                          'From soil to screen, in three quiet steps.',
                          style: soraStyle(
                            size: headingSize,
                            color: AppColors.onDarkTitle,
                            height: 1.15,
                            letterSpacing: width >= 1000
                                ? mix(-0.9, -1.2, t)
                                : -0.9,
                          ),
                        ),
                        SizedBox(height: width >= 1000 ? 50 : 28),
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.inkLine,
                        ),
                        const SizedBox(height: 42),
                        stepsLayout,
                        SizedBox(height: compact ? 56 : (width >= 1000 ? 118 : 72)),
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.inkLineSoft,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'A screening guide, not a diagnosis.',
                          style: interStyle(
                            size: 14,
                            color: AppColors.onDarkNote,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.icon,
    required this.label,
    required this.title,
    required this.body,
    required this.mobile,
  });

  final IconData icon;
  final String label;
  final String title;
  final String body;
  final bool mobile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: AppColors.inkCard,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 24, color: AppColors.mint),
        ),
        const SizedBox(height: 22),
        Text(
          label,
          style: interStyle(
            size: 12,
            color: AppColors.onDarkMuted,
            weight: FontWeight.w600,
            height: 1.4,
            letterSpacing: 1.8,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          title,
          style: soraStyle(
            size: mobile ? 27 : 30,
            color: AppColors.onDarkTitle,
            height: 1.25,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Text(
            body,
            style: interStyle(
              size: mobile ? 16 : 17,
              color: AppColors.onDark,
              height: 1.62,
            ),
          ),
        ),
      ],
    );
  }
}
