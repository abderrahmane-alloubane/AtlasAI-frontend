import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme.dart';
import 'primitives.dart';

enum NavDestination { home, water, leaf, about }

class SiteNavBar extends StatelessWidget {
  const SiteNavBar({
    super.key,
    required this.active,
    required this.onSelect,
    required this.lifted,
    this.compact = false,
  });

  final NavDestination active;
  final ValueChanged<NavDestination> onSelect;
  final bool lifted;
  final bool compact;

  static const _items = <_NavSpec>[
    _NavSpec(NavDestination.home, 'Home', Icons.home_outlined),
    _NavSpec(NavDestination.water, 'Water', Icons.water_drop_outlined),
    _NavSpec(NavDestination.about, 'About', Icons.info_outline_rounded),
    _NavSpec(NavDestination.leaf, 'Leaf', Icons.eco_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final radius = compact ? 30.0 : 34.0;
    final padding = compact ? 8.0 : 10.0;
    final gap = compact ? 6.0 : 8.0;
    final itemSize = compact ? 44.0 : 48.0;
    final itemRadius = compact ? 14.0 : 16.0;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.heroShadow.withValues(alpha: 0.28),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            padding: EdgeInsets.all(padding),
            decoration: BoxDecoration(
              color: AppColors.ink.withValues(alpha: lifted ? 0.86 : 0.5),
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.38),
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) SizedBox(width: gap),
                  _NavItem(
                    spec: _items[i],
                    active: active == _items[i].destination,
                    size: itemSize,
                    radius: itemRadius,
                    iconSize: compact ? 22 : 24,
                    onTap: () => onSelect(_items[i].destination),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavSpec {
  const _NavSpec(this.destination, this.label, this.icon);

  final NavDestination destination;
  final String label;
  final IconData icon;
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.spec,
    required this.active,
    required this.size,
    required this.radius,
    required this.iconSize,
    required this.onTap,
  });

  final _NavSpec spec;
  final bool active;
  final double size;
  final double radius;
  final double iconSize;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.active;
    final background = active
        ? AppColors.mint
        : Colors.white.withValues(alpha: _hovered ? 0.20 : 0.10);
    final foreground = active ? AppColors.ink : AppColors.paper;

    return Tooltip(
      message: widget.spec.label,
      waitDuration: const Duration(milliseconds: 350),
      child: Semantics(
        button: true,
        selected: active,
        label: widget.spec.label,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(widget.radius),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(widget.radius),
                hoverColor: Colors.transparent,
                splashColor: active
                    ? AppColors.ink.withValues(alpha: 0.10)
                    : Colors.white.withValues(alpha: 0.18),
                focusColor: Colors.white.withValues(alpha: 0.24),
                child: Icon(
                  widget.spec.icon,
                  size: widget.iconSize,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.size, this.onTap});

  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      filterQuality: FilterQuality.high,
      semanticLabel: 'Atlas AI',
    );
    if (onTap == null) return image;
    return Semantics(
      button: true,
      label: 'Atlas AI, back to top',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: image,
        ),
      ),
    );
  }
}

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ink,
      child: ContentWidth(
        builder: (context, width) {
          final stacked = width < 720;
          final brand = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Atlas AI',
                style: soraStyle(
                  size: 26,
                  color: AppColors.onDarkTitle,
                  height: 1.3,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Text(
                  'A group project about soil, leaves and simpler decisions.',
                  style: interStyle(
                    size: 15,
                    color: AppColors.footerTagline,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          );

          final credit = Column(
            crossAxisAlignment:
                stacked ? CrossAxisAlignment.start : CrossAxisAlignment.end,
            children: [
              Text(
                'Made together by the Atlas team.',
                textAlign: stacked ? TextAlign.left : TextAlign.right,
                style: interStyle(
                  size: 15,
                  color: AppColors.footerCredit,
                  weight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                'Concept design · 2026',
                textAlign: stacked ? TextAlign.left : TextAlign.right,
                style: interStyle(
                  size: 13,
                  color: AppColors.onDarkNote,
                  height: 1.5,
                ),
              ),
            ],
          );

          if (stacked) {
            return Padding(
              padding: const EdgeInsets.only(top: 36, bottom: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  brand,
                  const SizedBox(height: 24),
                  Container(height: 1, color: AppColors.inkLine),
                  const SizedBox(height: 24),
                  credit,
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.only(top: 42, bottom: 50),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: brand),
                const SizedBox(width: 32),
                credit,
              ],
            ),
          );
        },
      ),
    );
  }
}
