import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';

class ContentWidth extends StatelessWidget {
  const ContentWidth({
    super.key,
    required this.builder,
    this.maxWidth = 1640,
  });

  final Widget Function(BuildContext context, double contentWidth) builder;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.maxWidth;
        final double side;
        if (viewport >= 1200) {
          side = math.max(64, (viewport - maxWidth) / 2);
        } else if (viewport >= 768) {
          side = 40;
        } else {
          side = 20;
        }
        final content = math.min(maxWidth, math.max(0.0, viewport - side * 2));
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: side),
          child: Center(
            child: SizedBox(width: content, child: builder(context, content)),
          ),
        );
      },
    );
  }
}

class PillButton extends StatefulWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.primary = true,
    this.minWidth = 0,
    this.height = 56,
  });

  final String label;
  final VoidCallback onPressed;
  final bool primary;
  final double minWidth;
  final double height;

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.primary;
    final radius = BorderRadius.circular(widget.height / 2);
    final background = primary
        ? (_hovered ? const Color(0xFF1A4431) : AppColors.ink)
        : (_hovered ? AppColors.panel : AppColors.paper);
    final borderColor = primary
        ? Colors.transparent
        : (_hovered ? AppColors.buttonBorderHover : AppColors.buttonBorder);
    final textColor = primary ? AppColors.paper : AppColors.ink;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: AnimatedScale(
        scale: _pressed ? 0.975 : (_hovered ? 1.015 : 1),
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: widget.height,
          constraints: BoxConstraints(minWidth: widget.minWidth),
          decoration: BoxDecoration(
            color: background,
            borderRadius: radius,
            border: Border.all(color: borderColor, width: 1),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.ink.withValues(alpha: primary ? 0.22 : 0.10),
                      blurRadius: primary ? 22 : 18,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : const [],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onPressed,
              onHighlightChanged: (value) => setState(() => _pressed = value),
              customBorder: StadiumBorder(),
              hoverColor: Colors.transparent,
              splashColor: primary
                  ? AppColors.paper.withValues(alpha: 0.14)
                  : AppColors.ink.withValues(alpha: 0.06),
              focusColor: primary
                  ? AppColors.paper.withValues(alpha: 0.22)
                  : AppColors.ink.withValues(alpha: 0.10),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Center(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: interStyle(
                      size: 17,
                      color: textColor,
                      weight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RingCluster {
  const RingCluster({required this.center, required this.radii});

  final Offset center;
  final List<double> radii;
}

class RingsPainter extends CustomPainter {
  const RingsPainter({
    required this.clusters,
    required this.color,
    this.strokeWidth = 1.5,
  });

  final List<RingCluster> clusters;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color
      ..isAntiAlias = true;
    for (final cluster in clusters) {
      for (final radius in cluster.radii) {
        canvas.drawCircle(cluster.center, radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(RingsPainter oldDelegate) {
    return oldDelegate.clusters != clusters ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

class LeafGlyph extends StatelessWidget {
  const LeafGlyph({
    super.key,
    this.size = 24,
    this.color = AppColors.accent,
    this.veinColor,
    this.outlineColor,
  });

  final double size;
  final Color color;
  final Color? veinColor;
  final Color? outlineColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _LeafGlyphPainter(
          color: color,
          veinColor: veinColor,
          outlineColor: outlineColor,
        ),
      ),
    );
  }
}

class _LeafGlyphPainter extends CustomPainter {
  const _LeafGlyphPainter({
    required this.color,
    required this.veinColor,
    required this.outlineColor,
  });

  final Color color;
  final Color? veinColor;
  final Color? outlineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24;
    canvas.save();
    canvas.scale(scale, scale);

    final leaf = Path()
      ..moveTo(4.6, 19.5)
      ..cubicTo(3.9, 11.2, 9.2, 4.7, 20.2, 3.9)
      ..cubicTo(20.4, 14.2, 14.8, 20.3, 4.6, 19.5)
      ..close();

    canvas.drawPath(leaf, Paint()..color = color);

    if (outlineColor != null) {
      canvas.drawPath(
        leaf,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..strokeJoin = StrokeJoin.round
          ..color = outlineColor!,
      );
    }

    final vein = veinColor ?? outlineColor;
    if (vein != null) {
      final veinPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..color = vein;
      canvas.drawPath(
        Path()
          ..moveTo(6.6, 17.4)
          ..quadraticBezierTo(10.6, 15.2, 15.4, 8.8),
        veinPaint,
      );
      canvas.drawPath(
        Path()
          ..moveTo(10.2, 14.2)
          ..quadraticBezierTo(11.2, 12.3, 11.3, 10.4),
        veinPaint..strokeWidth = 1.25,
      );
      canvas.drawPath(
        Path()
          ..moveTo(12.2, 12)
          ..quadraticBezierTo(14.2, 12.1, 16.1, 11.4),
        veinPaint,
      );
      canvas.drawPath(
        Path()
          ..moveTo(4.6, 19.5)
          ..quadraticBezierTo(3.5, 21.2, 2.3, 22.3),
        veinPaint..strokeWidth = 1.8,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_LeafGlyphPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.veinColor != veinColor ||
        oldDelegate.outlineColor != outlineColor;
  }
}
