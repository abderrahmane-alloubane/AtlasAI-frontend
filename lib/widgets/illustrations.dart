import 'package:flutter/material.dart';

import '../theme.dart';
import 'primitives.dart';

const _waterIllustrationAsset = 'assets/images/water_illustration.png';
const _leafIllustrationAsset = 'assets/images/leaf_illustration.png';

class SignalIllustration extends StatelessWidget {
  const SignalIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: 750 / 300,
        child: FittedBox(
          fit: BoxFit.fill,
          child: SizedBox(
            width: 750,
            height: 300,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    _waterIllustrationAsset,
                    width: 750,
                    height: 300,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.medium,
                    gaplessPlayback: true,
                  ),
                ),
                Positioned(
                  left: 136,
                  top: 58,
                  child: Text(
                    'SOIL WATER',
                    style: interStyle(
                      size: 12,
                      color: AppColors.iconMuted,
                      weight: FontWeight.w600,
                      height: 1.4,
                      letterSpacing: 1.6,
                    ),
                  ),
                ),
                Positioned(
                  left: 136,
                  top: 72,
                  child: Text(
                    '64%',
                    style: soraStyle(
                      size: 40,
                      height: 1.15,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                Positioned(
                  left: 606,
                  top: 117,
                  child: Text(
                    'Sensor live',
                    style: interStyle(
                      size: 14.5,
                      weight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LeafArtwork extends StatelessWidget {
  const LeafArtwork({
    super.key,
    this.showResult = true,
    this.scanProgress,
  });

  final bool showResult;
  final double? scanProgress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 750,
      height: 300,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              _leafIllustrationAsset,
              width: 750,
              height: 300,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.medium,
              gaplessPlayback: true,
            ),
          ),
          if (!showResult)
            Positioned(
              left: 36,
              top: 204,
              width: 184,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.illustration,
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          if (showResult)
            Positioned(
              left: 36,
              top: 204,
              width: 184,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 22),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'No signs found',
                          style: interStyle(
                            size: 15,
                            weight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          if (scanProgress != null)
            Positioned(
              left: 246,
              top: 60 + 178 * scanProgress!.clamp(0.0, 1.0),
              width: 266,
              height: 3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.ink.withValues(alpha: 0.32),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class LeafArtworkFrame extends StatelessWidget {
  const LeafArtworkFrame({
    super.key,
    this.showResult = true,
    this.scanProgress,
  });

  final bool showResult;
  final double? scanProgress;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: 750 / 300,
        child: FittedBox(
          fit: BoxFit.fill,
          child: LeafArtwork(
            showResult: showResult,
            scanProgress: scanProgress,
          ),
        ),
      ),
    );
  }
}

class AppPreview extends StatelessWidget {
  const AppPreview({
    super.key,
    required this.compact,
    this.onTakePhoto,
  });

  final bool compact;
  final VoidCallback? onTakePhoto;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: AspectRatio(
              aspectRatio: 360 / 430,
              child: FittedBox(
                fit: BoxFit.fill,
                child: SizedBox(
                  width: 360,
                  height: 430,
                  child: _CompactPreviewCanvas(onTakePhoto: onTakePhoto),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: AspectRatio(
        aspectRatio: 780 / 560,
        child: FittedBox(
          fit: BoxFit.fill,
          child: SizedBox(
            width: 780,
            height: 560,
            child: _WidePreviewCanvas(onTakePhoto: onTakePhoto),
          ),
        ),
      ),
    );
  }
}

class _WidePreviewCanvas extends StatelessWidget {
  const _WidePreviewCanvas({this.onTakePhoto});

  final VoidCallback? onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: AppColors.preview)),
        Positioned.fill(
          child: CustomPaint(
            painter: RingsPainter(
              color: AppColors.previewRing,
              clusters: const [
                RingCluster(center: Offset(770, 190), radii: [190, 128]),
                RingCluster(center: Offset(150, 650), radii: [150, 96]),
              ],
            ),
          ),
        ),
        Positioned(
          left: 244,
          top: 16,
          child: PhoneMockup(onTakePhoto: onTakePhoto),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: AppColors.panelBorder, width: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CompactPreviewCanvas extends StatelessWidget {
  const _CompactPreviewCanvas({this.onTakePhoto});

  final VoidCallback? onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: AppColors.preview)),
        Positioned.fill(
          child: CustomPaint(
            painter: RingsPainter(
              color: AppColors.previewRing,
              clusters: const [
                RingCluster(center: Offset(336, 6), radii: [176, 120]),
                RingCluster(center: Offset(4, 432), radii: [140, 92]),
              ],
            ),
          ),
        ),
        Positioned(
          left: 69,
          top: 14,
          width: 222,
          height: 402.8,
          child: FittedBox(
            fit: BoxFit.fill,
            child: PhoneMockup(onTakePhoto: onTakePhoto),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.panelBorder, width: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key, this.onTakePhoto});

  static const double designWidth = 292;
  static const double designHeight = 530;

  final VoidCallback? onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: designWidth,
      height: designHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(46),
        child: ColoredBox(
          color: AppColors.ink,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: 10,
                top: 10,
                width: 272,
                height: 510,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(38),
                  ),
                ),
              ),
              Positioned(
                left: 107,
                top: 18,
                width: 78,
                height: 22,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              Positioned(
                left: 28,
                top: 20,
                child: Text(
                  '9:41',
                  style: interStyle(
                    size: 11.5,
                    weight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
              const _StatusBar(),
              Positioned(
                left: 28,
                top: 58,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: const LeafGlyph(size: 16, color: AppColors.mint),
                ),
              ),
              Positioned(
                left: 64,
                top: 58,
                child: Text(
                  'Atlas AI',
                  style: interStyle(
                    size: 16.5,
                    weight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
              Positioned(
                left: 64,
                top: 81,
                child: Text(
                  'Plot A',
                  style: interStyle(
                    size: 12,
                    color: AppColors.copyMuted,
                    height: 1.4,
                  ),
                ),
              ),
              const Positioned(left: 28, top: 114, child: _SoilWaterCard()),
              Positioned(
                left: 28,
                top: 256,
                child: _LeafCheckCard(onTakePhoto: onTakePhoto),
              ),
              Positioned(
                left: 106,
                top: 498,
                width: 80,
                height: 4,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.phoneIndicator,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    Widget bar(double left, double top, double height) {
      return Positioned(
        left: left,
        top: top,
        width: 2.5,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      );
    }

    return Stack(
      children: [
        bar(222, 26, 5),
        bar(227, 24, 7),
        bar(232, 22, 9),
        Positioned(
          left: 242,
          top: 22,
          width: 20,
          height: 10,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
        Positioned(
          left: 263,
          top: 26,
          width: 2,
          height: 3,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
      ],
    );
  }
}

class _SoilWaterCard extends StatelessWidget {
  const _SoilWaterCard();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 236,
      height: 128,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.previewCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 18,
              top: 14,
              child: Text(
                'SOIL WATER LEVEL',
                style: interStyle(
                  size: 10,
                  color: AppColors.iconMuted,
                  weight: FontWeight.w600,
                  height: 1.4,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Positioned(
              left: 18,
              top: 29,
              child: Text(
                '64%',
                style: soraStyle(
                  size: 38,
                  height: 1.15,
                  letterSpacing: -1,
                ),
              ),
            ),
            Positioned(
              left: 18,
              top: 88,
              width: 7,
              height: 7,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 32,
              top: 80,
              child: Text(
                'Within range',
                style: interStyle(
                  size: 12,
                  color: AppColors.leaf,
                  weight: FontWeight.w600,
                  height: 1.5,
                ),
              ),
            ),
            Positioned(
              left: 166,
              top: 16,
              width: 52,
              height: 94,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.previewTank,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            Positioned(
              left: 172,
              top: 62,
              width: 40,
              height: 42,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeafCheckCard extends StatelessWidget {
  const _LeafCheckCard({this.onTakePhoto});

  final VoidCallback? onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 236,
      height: 178,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.previewCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 18,
              top: 14,
              child: Text(
                'LEAF CHECK',
                style: interStyle(
                  size: 10,
                  color: AppColors.iconMuted,
                  weight: FontWeight.w600,
                  height: 1.4,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Positioned(
              left: 18,
              top: 34,
              width: 78,
              height: 78,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.previewTank,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: LeafGlyph(
                    size: 42,
                    color: AppColors.accent,
                    outlineColor: Color(0xFFEAF8EF),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 110,
              top: 40,
              child: Text(
                'Scan a leaf',
                style: interStyle(
                  size: 15,
                  weight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            Positioned(
              left: 110,
              top: 62,
              child: Text(
                'Use your camera',
                style: interStyle(
                  size: 12.5,
                  color: AppColors.copyMuted,
                  height: 1.4,
                ),
              ),
            ),
            Positioned(
              left: 110,
              top: 86,
              child: _PreviewButton(
                label: 'Take photo',
                onTap: onTakePhoto,
              ),
            ),
            Positioned(
              left: 18,
              top: 128,
              width: 200,
              height: 1,
              child: const ColoredBox(color: AppColors.panelBorder),
            ),
            Positioned(
              left: 18,
              top: 148,
              width: 7,
              height: 7,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 32,
              top: 139,
              child: Text(
                'Last scan · No signs found',
                style: interStyle(
                  size: 12.5,
                  color: AppColors.leaf,
                  weight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewButton extends StatelessWidget {
  const _PreviewButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label — open the leaf scan preview',
      child: SizedBox(
        width: 92,
        height: 30,
        child: Material(
          color: AppColors.ink,
          borderRadius: BorderRadius.circular(15),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            hoverColor: AppColors.paper.withValues(alpha: 0.10),
            splashColor: AppColors.paper.withValues(alpha: 0.18),
            focusColor: AppColors.paper.withValues(alpha: 0.22),
            child: Center(
              child: Text(
                label,
                style: interStyle(
                  size: 12,
                  color: AppColors.paper,
                  weight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

