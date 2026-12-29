import 'package:flutter/material.dart';

import 'sections/app_section.dart';
import 'sections/hero_section.dart';
import 'sections/how_section.dart';
import 'sections/intro_section.dart';
import 'sections/signals_section.dart';
import 'theme.dart';
import 'widgets/leaf_scan_dialog.dart';
import 'widgets/site_chrome.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _whatKey = GlobalKey();
  final GlobalKey _howKey = GlobalKey();
  final GlobalKey _appKey = GlobalKey();

  NavDestination _active = NavDestination.home;
  bool _lifted = false;
  bool _showBrand = true;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  double _heroHeightFor(double width) {
    if (width >= 1600) return 1080;
    if (width >= 768) return width * 9 / 16;
    return 430;
  }

  void _onScroll() {
    if (!_scroll.hasClients || !mounted) return;
    final offset = _scroll.offset;
    final media = MediaQuery.sizeOf(context);
    final lifted = offset > 12;
    final showBrand = offset < _heroHeightFor(media.width) * 0.55;

    var active = NavDestination.home;
    if (offset > 2) {
      final probe = media.height * 0.34;
      final ordered = <(GlobalKey, NavDestination)>[
        (_homeKey, NavDestination.home),
        (_whatKey, NavDestination.water),
        (_howKey, NavDestination.about),
        (_appKey, NavDestination.leaf),
      ];
      for (final entry in ordered) {
        final ctx = entry.$1.currentContext;
        if (ctx == null) continue;
        final box = ctx.findRenderObject();
        if (box is! RenderBox || !box.attached) continue;
        final top = box.localToGlobal(Offset.zero).dy;
        if (top <= probe) active = entry.$2;
      }
    }

    if (lifted != _lifted || showBrand != _showBrand || active != _active) {
      setState(() {
        _lifted = lifted;
        _showBrand = showBrand;
        _active = active;
      });
    }
  }

  Future<void> _scrollTo(
    GlobalKey key, {
    NavDestination? destination,
  }) async {
    final ctx = key.currentContext;
    if (ctx == null || !_scroll.hasClients) return;
    final box = ctx.findRenderObject();
    if (box is! RenderBox) return;
    if (destination != null && destination != _active) {
      setState(() => _active = destination);
    }
    final media = MediaQuery.sizeOf(context);
    final clearance = media.width >= 1200 ? 108 : 96.0;
    final raw = _scroll.offset + box.localToGlobal(Offset.zero).dy - clearance;
    final target = raw.clamp(0.0, _scroll.position.maxScrollExtent).toDouble();
    await _scroll.animateTo(
      target,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _scrollToTop() async {
    if (!_scroll.hasClients) return;
    if (_active != NavDestination.home) {
      setState(() => _active = NavDestination.home);
    }
    await _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _handleNav(NavDestination destination) {
    switch (destination) {
      case NavDestination.home:
        _scrollToTop();
      case NavDestination.water:
        _scrollTo(_whatKey, destination: NavDestination.water);
      case NavDestination.leaf:
        _scrollTo(_appKey, destination: NavDestination.leaf);
      case NavDestination.about:
        _scrollTo(_howKey, destination: NavDestination.about);
    }
  }

  void _openLeafScanDemo() {
    showDialog<void>(
      context: context,
      barrierColor: AppColors.ink.withValues(alpha: 0.56),
      builder: (context) => const LeafScanDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final viewport = constraints.maxWidth;
          final compactNav = viewport < 480;
          final wideChrome = viewport >= 768;

          final double brandSize;
          if (viewport >= 1200) {
            brandSize = 60;
          } else if (viewport >= 768) {
            brandSize = 52;
          } else if (viewport >= 360) {
            brandSize = 44;
          } else {
            brandSize = 38;
          }

          final brandLeft = viewport >= 1200 ? 31.0 : (wideChrome ? 24.0 : 16.0);
          final brandTop = viewport >= 1200 ? 38.0 : (wideChrome ? 30.0 : 20.0);
          final navTop = _lifted ? 12.0 : (wideChrome ? 34.0 : 16.0);

          return Stack(
            children: [
              SingleChildScrollView(
                controller: _scroll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    KeyedSubtree(
                      key: _homeKey,
                      child: const HeroSection(),
                    ),
                    IntroSection(
                      onHowItWorks: () => _scrollTo(
                        _howKey,
                        destination: NavDestination.about,
                      ),
                      onLeafScan: _openLeafScanDemo,
                    ),
                    KeyedSubtree(
                      key: _whatKey,
                      child: const SignalsSection(),
                    ),
                    KeyedSubtree(
                      key: _howKey,
                      child: const HowSection(),
                    ),
                    KeyedSubtree(
                      key: _appKey,
                      child: AppSection(onTakePhoto: _openLeafScanDemo),
                    ),
                    const SiteFooter(),
                  ],
                ),
              ),
              Positioned(
                left: brandLeft,
                top: brandTop,
                child: IgnorePointer(
                  ignoring: !_showBrand,
                  child: AnimatedOpacity(
                    opacity: _showBrand ? 1 : 0,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    child: AnimatedSlide(
                      offset: _showBrand ? Offset.zero : const Offset(0, -0.35),
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      child: BrandMark(
                        size: brandSize,
                        onTap: _scrollToTop,
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedPositioned(
                left: 0,
                right: 0,
                top: navTop,
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOut,
                child: Center(
                  child: SiteNavBar(
                    active: _active,
                    lifted: _lifted,
                    compact: compactNav,
                    onSelect: _handleNav,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
