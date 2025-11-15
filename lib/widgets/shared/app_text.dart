import 'package:flutter/material.dart';
// Using local Mikado font family defined in pubspec.yaml

enum AppTextSize { xs, sm, base, md, lg, xl, xl2, xl3, xl4, xl5, xl6 }

class AppText extends StatelessWidget {
  final String text;
  final AppTextSize size;
  final Color? color;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final TextDecoration? decoration;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppText(
    this.text, {
    super.key,
    this.size = AppTextSize.base,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.decoration,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Size mapping
    final fontSize = _getFontSize();

    // Color mapping - use provided color or default to onSurface
    final textColor = color ?? colorScheme.onSurface;

    // Build TextStyle with Mikado family; weight/style map to registered fonts
    final base = theme.textTheme.bodyMedium;
    final textStyle = (base ?? const TextStyle())
        .copyWith(
          fontFamily: 'Mikado',
          fontSize: fontSize,
          color: textColor,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: decoration,
        )
        .merge(style);

    return Text(
      text,
      style: textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  double _getFontSize() {
    switch (size) {
      case AppTextSize.xs:
        return 10.0;
      case AppTextSize.sm:
        return 12.0;
      case AppTextSize.base:
        return 14.0;
      case AppTextSize.md:
        return 16.0;
      case AppTextSize.lg:
        return 18.0;
      case AppTextSize.xl:
        return 22.0;
      case AppTextSize.xl2:
        return 26.0;
      case AppTextSize.xl3:
        return 28.0;
      case AppTextSize.xl4:
        return 32.0;
      case AppTextSize.xl5:
        return 40.0;
      case AppTextSize.xl6:
        return 48.0;
    }
  }
}
