import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/glass_tokens.dart';
import '../../theme/liquid_glass_chrome.dart';

/// Tokenized loading indicator over [GlassProgressIndicator].
class GlassBusyIndicator extends StatelessWidget {
  const GlassBusyIndicator({
    super.key,
    this.value,
    this.linear = false,
    this.semanticLabel,
    this.color,
  });

  /// When non-null (`0..1`), shows determinate progress; otherwise indeterminate.
  final double? value;

  /// Use a linear bar instead of the circular spinner.
  final bool linear;

  final String? semanticLabel;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final tint = color ?? tokens.selectedIcon;

    if (linear) {
      return GlassProgressIndicator.linear(
        value: value,
        height: tokens.busyStrokeWidth * 1.6,
        color: tint,
        useOwnLayer: true,
        quality: AppLiquidGlass.effectiveQuality,
        settings: tokens.isDark ? AppLiquidGlass.darkChrome : null,
        semanticLabel: semanticLabel,
      );
    }

    return GlassProgressIndicator.circular(
      value: value,
      size: tokens.busyIndicatorSize,
      strokeWidth: tokens.busyStrokeWidth,
      color: tint,
      useOwnLayer: true,
      quality: AppLiquidGlass.effectiveQuality,
      settings: tokens.isDark ? AppLiquidGlass.darkChrome : null,
      semanticLabel: semanticLabel,
    );
  }
}
