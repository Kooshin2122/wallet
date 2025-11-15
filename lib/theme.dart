import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff296bf5),
      surfaceTint: Color(0xff296bf5),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffd6e3ff),
      onPrimaryContainer: Color(0xff284777),
      secondary: Color(0xff475c96),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffa8bcfd),
      onSecondaryContainer: Color(0xff354a84),
      tertiary: Color(0xff902bad),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffac48c8),
      onTertiaryContainer: Color(0xfffffbff),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfff5f5f5),
      onSurface: Color(0xff1c1b1f),
      onSurfaceVariant: Color(0xff6b6b6b),
      outline: Color(0xff74777f),
      outlineVariant: Color(0xffc4c6d0),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3036),
      inversePrimary: Color(0xffaac7ff),
      primaryFixed: Color(0xffdbe1ff),
      onPrimaryFixed: Color(0xff001849),
      primaryFixedDim: Color(0xffb3c5ff),
      onPrimaryFixedVariant: Color(0xff003fa5),
      secondaryFixed: Color(0xffdbe1ff),
      onSecondaryFixed: Color(0xff001849),
      secondaryFixedDim: Color(0xffb3c5ff),
      onSecondaryFixedVariant: Color(0xff2f447d),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff340043),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff770695),
      surfaceDim: Color(0xffe0e0e0),
      surfaceBright: Color(0xffffffff),
      surfaceContainerLowest: Color(0xfffafafa),
      surfaceContainerLow: Color(0xfff8f8f8),
      surfaceContainer: Color(0xffffffff),
      surfaceContainerHigh: Color(0xffeeeeee),
      surfaceContainerHighest: Color(0xffe6e6e6),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff003082),
      surfaceTint: Color(0xff0054d7),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff1a63ed),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff1c336b),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff566ba6),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff5e0077),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffa340c0),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffaf8ff),
      onSurface: Color(0xff0f1119),
      onSurfaceVariant: Color(0xff323644),
      outline: Color(0xff4e5261),
      outlineVariant: Color(0xff696c7c),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3039),
      inversePrimary: Color(0xffb3c5ff),
      primaryFixed: Color(0xff1a63ed),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff004bc2),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff566ba6),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff3d528c),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xffa340c0),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff8821a5),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffc5c6d1),
      surfaceBright: Color(0xfffaf8ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff2f3ff),
      surfaceContainer: Color(0xffe7e7f3),
      surfaceContainerHigh: Color(0xffdbdce8),
      surfaceContainerHighest: Color(0xffd0d1dc),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff00276c),
      surfaceTint: Color(0xff0054d7),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff0041aa),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff102961),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff314780),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff4e0063),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff7a0c98),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffaf8ff),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff282c39),
      outlineVariant: Color(0xff454957),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3039),
      inversePrimary: Color(0xffb3c5ff),
      primaryFixed: Color(0xff0041aa),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff002d7a),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff314780),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff182f67),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff7a0c98),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff580070),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffb7b8c3),
      surfaceBright: Color(0xfffaf8ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffeff0fc),
      surfaceContainer: Color(0xffe1e2ed),
      surfaceContainerHigh: Color(0xffd3d4df),
      surfaceContainerHighest: Color(0xffc5c6d1),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xff5e8bff),
      surfaceTint: Color(0xffb3c5ff),
      onPrimary: Color(0xff000825),
      primaryContainer: Color(0xffb3c5ff),
      onPrimaryContainer: Color(0xff002b75),
      secondary: Color(0xffb3c5ff),
      onSecondary: Color(0xff152d65),
      secondaryContainer: Color(0xff2f447d),
      onSecondaryContainer: Color(0xff9fb3f4),
      tertiary: Color(0xfff2afff),
      onTertiary: Color(0xff55006b),
      tertiaryContainer: Color(0xffcc66e7),
      onTertiaryContainer: Color(0xff180021),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff111218),
      onSurface: Color(0xffe6e1e5),
      onSurfaceVariant: Color(0xff9c9ca0),
      outline: Color(0xff8e9099),
      outlineVariant: Color(0xff44474e),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe2e2e9),
      inversePrimary: Color(0xff415f91),
      primaryFixed: Color(0xffdbe1ff),
      onPrimaryFixed: Color(0xff001849),
      primaryFixedDim: Color(0xffb3c5ff),
      onPrimaryFixedVariant: Color(0xff003fa5),
      secondaryFixed: Color(0xffdbe1ff),
      onSecondaryFixed: Color(0xff001849),
      secondaryFixedDim: Color(0xffb3c5ff),
      onSecondaryFixedVariant: Color(0xff2f447d),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff340043),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff770695),
      surfaceDim: Color(0xff000000),
      surfaceBright: Color(0xff383838),
      surfaceContainerLowest: Color(0xff0a0a0a),
      surfaceContainerLow: Color(0xff121212),
      surfaceContainer: Color(0xff1d2025),
      surfaceContainerHigh: Color(0xff242424),
      surfaceContainerHighest: Color(0xff2e2e2e),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xff5e8bff),
      surfaceTint: Color(0xffb3c5ff),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffd2dbff),
      onPrimaryContainer: Color(0xff00215f),
      secondary: Color(0xffd2dbff),
      onSecondary: Color(0xff06225a),
      secondaryContainer: Color(0xff7a8fcd),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xfffaceff),
      onTertiary: Color(0xff440056),
      tertiaryContainer: Color(0xffcc66e7),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff11131b),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffd9dbee),
      outline: Color(0xffaeb1c2),
      outlineVariant: Color(0xff8c90a0),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe1e2ed),
      inversePrimary: Color(0xff0040a7),
      primaryFixed: Color(0xffdbe1ff),
      onPrimaryFixed: Color(0xff000e33),
      primaryFixedDim: Color(0xffb3c5ff),
      onPrimaryFixedVariant: Color(0xff003082),
      secondaryFixed: Color(0xffdbe1ff),
      onSecondaryFixed: Color(0xff000e33),
      secondaryFixedDim: Color(0xffb3c5ff),
      onSecondaryFixedVariant: Color(0xff1c336b),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff23002f),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff5e0077),
      surfaceDim: Color(0xff11131b),
      surfaceBright: Color(0xff42444d),
      surfaceContainerLowest: Color(0xff05070e),
      surfaceContainerLow: Color(0xff1b1d26),
      surfaceContainer: Color(0xff252830),
      surfaceContainerHigh: Color(0xff30323b),
      surfaceContainerHighest: Color(0xff3b3d46),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffadc1ff),
      surfaceTint: Color(0xffb3c5ff),
      onPrimary: Color(0xff000825),
      primaryContainer: Color(0xffedefff),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xffedefff),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffadc1ff),
      onSecondaryContainer: Color(0xff000927),
      tertiary: Color(0xffffeafe),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xfff0a9ff),
      onTertiaryContainer: Color(0xff180021),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff11131b),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffedefff),
      outlineVariant: Color(0xffbfc2d3),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe1e2ed),
      inversePrimary: Color(0xff0040a7),
      primaryFixed: Color(0xffdbe1ff),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffb3c5ff),
      onPrimaryFixedVariant: Color(0xff000e33),
      secondaryFixed: Color(0xffdbe1ff),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffb3c5ff),
      onSecondaryFixedVariant: Color(0xff000e33),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff23002f),
      surfaceDim: Color(0xff11131b),
      surfaceBright: Color(0xff4e5059),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff1d1f28),
      surfaceContainer: Color(0xff2e3039),
      surfaceContainerHigh: Color(0xff393b44),
      surfaceContainerHighest: Color(0xff444650),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
