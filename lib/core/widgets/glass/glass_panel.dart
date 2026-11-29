import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/glass_tokens.dart';
import '../../theme/liquid_glass_chrome.dart';

/// Tokenized content surface over [GlassContainer.card].
///
/// Prefer [GlassSurfaceStyle.solid] for inset list cards; use glass when the
/// panel floats above content.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.surfaceStyle = GlassSurfaceStyle.glass,
    this.clipBehavior = Clip.none,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final GlassSurfaceStyle surfaceStyle;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final resolvedPadding = padding ?? EdgeInsets.all(tokens.panelPadding);

    return GlassContainer.card(
      useOwnLayer: surfaceStyle == GlassSurfaceStyle.glass,
      quality: AppLiquidGlass.effectiveQuality,
      settings: tokens.isDark ? AppLiquidGlass.darkChrome : null,
      surfaceStyle: surfaceStyle,
      padding: resolvedPadding,
      margin: margin,
      width: width,
      height: height,
      clipBehavior: clipBehavior,
      shape: LiquidRoundedSuperellipse(
        borderRadius: tokens.panelCornerRadius,
      ),
      child: child,
    );
  }
}
