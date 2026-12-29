import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width >= 1600 ? 1080.0 : (width >= 768 ? width * 9 / 16 : 430.0);
        final alignment = width < 768
            ? const Alignment(0.52, 0.5)
            : Alignment.center;

        return SizedBox(
          width: width,
          height: height,
          child: Image.asset(
            'assets/images/hero.jpg',
            width: width,
            height: height,
            fit: BoxFit.cover,
            alignment: alignment,
            filterQuality: FilterQuality.high,
            gaplessPlayback: true,
            semanticLabel:
                'A farmer in a field photographing a leaf with a phone, '
                'surrounded by a glowing network of soil and leaf sensor symbols.',
          ),
        );
      },
    );
  }
}
