import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart'
    show Brightness, BuildContext, Color, Theme;

/// Liquid-glass chrome recipes + platform-aware quality/settings helpers.
///
/// Target look is the Impeller **premium** SS3 style (iOS/Android).
/// Web cannot run premium refraction, so Standard recipes push rim, blur, and
/// lens contrast as close as the lightweight shader allows — never downgrade
/// Impeller to match web.
///
/// Dark **bars / nav** use Apple’s **regular** Liquid Glass (`ios27Dark`):
/// blur + frost + body shade so icons stay legible. Fully clear glass is only
/// for media overlays (HIG: clear vs regular).
abstract final class AppLiquidGlass {
  /// Impeller dark bar / platter — package iOS 27 **regular** dark glass.
  ///
  /// Not fully transparent: Apple’s tab bars float but remain optically dense
  /// enough that content behind doesn’t wash out glyphs.
  static const LiquidGlassSettings darkChrome = LiquidGlassSettings.ios27Dark;

  /// Standard/web dark capsule — approximate regular dark glass without
  /// Impeller refraction (more fill / blur / shade than clear glass).
  static final LiquidGlassSettings darkChromeStandard =
      LiquidGlassSettings.ios27Dark.copyWith(
    glassColor: const Color(0x331C1C1E),
    frost: 10,
    frostOpacity: 0.72,
    frostWeight: 0.6,
    frostClamp: -0.35,
    blur: 2.5,
    blurWeight: 1.4,
    bodyShade: 0.38,
    thickness: 28,
    refractiveIndex: 1.18,
    rimShade: 0.75,
    rimShadeEnds: 0.4,
    rimLight: 1.0,
    fresnelStrength: 0.08,
    ambientStrength: 0.1,
    ambientRim: 0.65,
    lightIntensity: 0.18,
    lightAngle: -1.5707963267948966,
    edgeAbsorption: 0.05,
    saturation: 1.25,
    chromaticAberration: 0,
    shadowElevation: 0,
    backerColor: const Color(0x66101012),
    whitenStrength: 0,
    standardOpacityMultiplier: 1.2,
  );

  /// Impeller tab / segmented indicator (SS3 classic look).
  static const LiquidGlassSettings darkIndicator =
      LiquidGlassSettings.classicIndicator;

  /// Standard/web selection lens — clearer than the bar (small glass stays
  /// clearer per Apple; bar stays denser).
  static final LiquidGlassSettings darkIndicatorStandard =
      LiquidGlassSettings.ios27Indicator.copyWith(
    glassColor: const Color(0x14FFFFFF),
    thickness: 30,
    blur: 0,
    frost: 0,
    refractiveIndex: 1.08,
    lightIntensity: 0.12,
    ambientStrength: 0.03,
    rimLight: 1.0,
    rimShade: 0.85,
    rimShadeEnds: 0.45,
    bodyShade: 0,
    saturation: 1.2,
    chromaticAberration: 0,
    whitenStrength: 0,
    standardOpacityMultiplier: 1.0,
  );

  /// Impeller slider/switch thumb — package iOS 27 indicator optics (SS3 rim).
  /// Never reuse [darkChrome]; platter recipes kill thumb reflection.
  static const LiquidGlassSettings darkThumb =
      LiquidGlassSettings.ios27Indicator;

  /// Standard/web slider/switch thumb — clear glass + polar rim sheen.
  static final LiquidGlassSettings darkThumbStandard =
      LiquidGlassSettings.ios27Indicator.copyWith(
    glassColor: const Color(0x18FFFFFF),
    blur: 0,
    frost: 0,
    thickness: 24,
    rimLight: 1.0,
    rimShade: 1.0,
    rimShadeEnds: 0.56,
    lightIntensity: 0.25,
    ambientStrength: 0.06,
    bodyShade: 0,
    whitenStrength: 0,
    standardOpacityMultiplier: 1.0,
  );

  /// Premium on Impeller (SS3); Standard on web (package also caps premium → standard).
  static GlassQuality qualityOf(BuildContext context) =>
      kIsWeb ? GlassQuality.standard : GlassQuality.premium;

  /// Dark bar/platter settings for the active platform; light uses theme default.
  static LiquidGlassSettings? barSettings(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) return null;
    return kIsWeb ? darkChromeStandard : darkChrome;
  }

  /// Tab / segmented indicator settings for the active platform + brightness.
  static LiquidGlassSettings indicatorSettings(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return LiquidGlassSettings.classicIndicator;
    }
    return kIsWeb ? darkIndicatorStandard : darkIndicator;
  }

  /// Slider / switch thumb settings. Light mode leaves package defaults;
  /// dark uses indicator-rim recipes, never platter chrome.
  static LiquidGlassSettings? thumbSettings(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) return null;
    return kIsWeb ? darkThumbStandard : darkThumb;
  }

  static final GlassThemeData themeData = GlassThemeData(
    light: GlassThemeVariant.ios27Light,
    dark: GlassThemeVariant(
      quality: GlassQuality.premium,
      settings: GlassThemeSettings.ios27Dark,
    ),
  );
}
