import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/primitives.dart';

class IntroSection extends StatelessWidget {
  const IntroSection({
    super.key,
    required this.onHowItWorks,
    required this.onLeafScan,
  });

  final VoidCallback onHowItWorks;
  final VoidCallback onLeafScan;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.paper,
      child: ContentWidth(
        builder: (context, width) {
          final t = ((width - 1000) / 640).clamp(0.0, 1.0);
          final wide = width >= 1000;
          final copy = _IntroCopy(
            width: width,
            t: t,
            wide: wide,
            onHowItWorks: onHowItWorks,
            onLeafScan: onLeafScan,
          );
          final panel = _GlancePanel(wide: wide);
          if (wide) {
            return Padding(
              padding: EdgeInsets.only(top: mix(68, 88, t), bottom: 44),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 760, child: copy),
                  SizedBox(width: mix(48, 80, t)),
                  Expanded(flex: 800, child: panel),
                ],
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(top: 52, bottom: 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                copy,
                const SizedBox(height: 40),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: panel,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _IntroCopy extends StatelessWidget {
  const _IntroCopy({
    required this.width,
    required this.t,
    required this.wide,
    required this.onHowItWorks,
    required this.onLeafScan,
  });

  final double width;
  final double t;
  final bool wide;
  final VoidCallback onHowItWorks;
  final VoidCallback onLeafScan;

  @override
  Widget build(BuildContext context) {
    final headlineSize = wide ? mix(56, 92, t) : 54.0;
    final copySize = wide ? mix(18.5, 22, t) : (width < 480 ? 17.0 : 19.0);
    final eyebrowSize = wide ? mix(12.5, 13.5, t) : 12.2;

    final buttons = width < 460
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PillButton(
                label: 'How it works',
                onPressed: onHowItWorks,
              ),
              const SizedBox(height: 12),
              PillButton(
                label: 'Leaf scan',
                onPressed: onLeafScan,
                primary: false,
              ),
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PillButton(
                label: 'How it works',
                onPressed: onHowItWorks,
                minWidth: 214,
              ),
              const SizedBox(width: 16),
              PillButton(
                label: 'Leaf scan',
                onPressed: onLeafScan,
                primary: false,
                minWidth: 186,
              ),
            ],
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 12.5, 24, 12.5),
          decoration: BoxDecoration(
            color: AppColors.pill,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  'ATLAS AI  ·  SOIL & LEAF MONITORING',
                  style: interStyle(
                    size: eyebrowSize,
                    color: AppColors.leaf,
                    weight: FontWeight.w600,
                    height: 1.4,
                    letterSpacing: wide ? mix(1.2, 1.6, t) : 1.15,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'Watch the water.\nRead the leaf.',
              style: soraStyle(
                size: headlineSize,
                height: 1.04,
                letterSpacing: wide ? mix(-1.5, -2.5, t) : -1.6,
              ),
            ),
          ),
        ),
        SizedBox(height: wide ? mix(28, 36, t) : 26),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: Text(
            'Atlas AI is a simple way to listen to a plant. Soil sensors watch '
            'the water level below ground. When you want a closer look, a leaf '
            'photo is checked by our crop-disease model.',
            style: interStyle(
              size: copySize,
              color: AppColors.copy,
              height: 1.55,
            ),
          ),
        ),
        SizedBox(height: wide ? mix(22, 25, t) : 26),
        buttons,
      ],
    );
  }
}

class _GlancePanel extends StatelessWidget {
  const _GlancePanel({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final compact = w < 560;
        final horizontal = compact ? 24.0 : 40.0;
        final top = compact ? 24.0 : 32.0;
        final bottom = compact ? 28.0 : 74.0;
        final divider = Container(height: 1, color: AppColors.panelBorder);

        final rows = <Widget>[];
        final items = <_GlanceItem>[
          const _GlanceItem(
            icon: Icons.water_drop_outlined,
            title: 'Soil water level',
            copy: 'A sensor in the ground reports water as it changes.',
            tag: 'Always on',
          ),
          const _GlanceItem(
            icon: Icons.eco_outlined,
            title: 'Leaf check',
            copy: 'Snap a leaf and let the model look for disease.',
            tag: 'On demand',
          ),
          const _GlanceItem(
            icon: Icons.add_rounded,
            title: 'One simple view',
            copy: 'Readings and results together, without the noise.',
            tag: 'In one place',
          ),
        ];

        for (var i = 0; i < items.length; i++) {
          rows.add(_GlanceRow(item: items[i], compact: compact));
          if (i < items.length - 1) {
            rows.add(SizedBox(height: compact ? 22 : 36));
            rows.add(divider);
            rows.add(SizedBox(height: compact ? 16 : 19));
          }
        }

        return DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.panel,
            borderRadius: BorderRadius.circular(compact ? 26 : 30),
            border: Border.all(color: AppColors.panelBorder, width: 1),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(horizontal, top, horizontal, bottom),
            child: Column(children: rows),
          ),
        );
      },
    );
  }
}

class _GlanceItem {
  const _GlanceItem({
    required this.icon,
    required this.title,
    required this.copy,
    required this.tag,
  });

  final IconData icon;
  final String title;
  final String copy;
  final String tag;
}

class _GlanceRow extends StatelessWidget {
  const _GlanceRow({required this.item, required this.compact});

  final _GlanceItem item;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tileSize = compact ? 44.0 : 52.0;
    final tile = Container(
      width: tileSize,
      height: tileSize,
      decoration: BoxDecoration(
        color: AppColors.tile,
        borderRadius: BorderRadius.circular(compact ? 14 : 16),
      ),
      alignment: Alignment.center,
      child: Icon(
        item.icon,
        size: compact ? 23 : 26,
        color: AppColors.leaf,
      ),
    );

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: interStyle(
            size: compact ? 18.5 : 21,
            weight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 496),
          child: Text(
            item.copy,
            style: interStyle(
              size: compact ? 15 : 16.5,
              color: AppColors.copy,
              height: 1.45,
            ),
          ),
        ),
      ],
    );

    final tag = Container(
      constraints: const BoxConstraints(minWidth: 112, minHeight: 28),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.tag,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        item.tag,
        textAlign: TextAlign.center,
        style: interStyle(
          size: compact ? 12 : 12.5,
          color: AppColors.leaf,
          weight: FontWeight.w600,
          height: 1.3,
        ),
      ),
    );

    if (compact) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          tile,
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textBlock,
                const SizedBox(height: 10),
                tag,
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        tile,
        const SizedBox(width: 22),
        Expanded(child: textBlock),
        const SizedBox(width: 16),
        Padding(padding: const EdgeInsets.only(top: 12), child: tag),
      ],
    );
  }
}
