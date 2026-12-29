import 'package:flutter/material.dart';

abstract final class AppColors {
  static const ink = Color(0xFF0F2A1D);
  static const inkSoft = Color(0xFF1F3D2E);
  static const inkCard = Color(0xFF173F2D);
  static const inkLine = Color(0xFF234B38);
  static const inkLineSoft = Color(0xFF1E4534);
  static const inkRing = Color(0xFF1E4A36);

  static const leaf = Color(0xFF1F7A4D);
  static const leafSoft = Color(0xFF7A9083);
  static const leafFaint = Color(0xFF7FA391);
  static const accent = Color(0xFF2FAE7B);
  static const mint = Color(0xFFA9F7CF);
  static const mintText = Color(0xFF8FE7C0);

  static const paper = Color(0xFFFFFFFF);
  static const panel = Color(0xFFF3F8F4);
  static const panelBorder = Color(0xFFDCEAE0);
  static const tile = Color(0xFFDFF3E7);
  static const tag = Color(0xFFE6F3EA);
  static const meta = Color(0xFFE4F2E8);
  static const pill = Color(0xFFEAF6EE);
  static const preview = Color(0xFFEAF4ED);
  static const previewRing = Color(0xFFD8EBDF);
  static const previewCard = Color(0xFFF1F8F3);
  static const previewTank = Color(0xFFDDEFE5);
  static const illustration = Color(0xFFE3F4E9);

  static const copy = Color(0xFF50685B);
  static const copyMuted = Color(0xFF7A9083);
  static const iconMuted = Color(0xFF6F8779);
  static const onDark = Color(0xFFA9C7B6);
  static const onDarkMuted = Color(0xFF7FB49D);
  static const onDarkNote = Color(0xFF7FA391);
  static const onDarkTitle = Color(0xFFF2FAF5);
  static const footerTagline = Color(0xFF9AB9A8);
  static const footerCredit = Color(0xFFCFE4D7);
  static const buttonBorder = Color(0xFFC9DCCF);
  static const buttonBorderHover = Color(0xFFA9C9B6);
  static const heroShadow = Color(0xFF07160E);
  static const phoneIndicator = Color(0xFFD5E3DA);
}

abstract final class AppFonts {
  static const sora = 'Sora';
  static const inter = 'Inter';
}

TextStyle soraStyle({
  required double size,
  Color color = AppColors.ink,
  double? height,
  double letterSpacing = 0,
}) {
  return TextStyle(
    fontFamily: AppFonts.sora,
    fontWeight: FontWeight.w600,
    fontSize: size,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

TextStyle interStyle({
  required double size,
  Color color = AppColors.ink,
  FontWeight weight = FontWeight.w400,
  double? height,
  double letterSpacing = 0,
}) {
  return TextStyle(
    fontFamily: AppFonts.inter,
    fontWeight: weight,
    fontSize: size,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

double mix(double a, double b, double t) => a + (b - a) * t;
