import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/glass_tokens.dart';
import '../../theme/liquid_glass_chrome.dart';

/// Visual weight for [GlassActionButton].
enum GlassActionButtonVariant {
  /// Primary CTA — prominent glass.
  primary,

  /// Secondary / default glass surface.
  secondary,

  /// Destructive action — red label / glow.
  destructive,
}

/// Tokenized label CTA over package [GlassButton.custom].
///
/// Prefer this over calling [GlassButton] directly so height, radius, quality,
/// and chrome settings stay consistent with [GlassTokens] / [AppLiquidGlass].
class GlassActionButton extends StatelessWidget {
  const GlassActionButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = GlassActionButtonVariant.primary,
    this.enabled = true,
    this.expand = false,
    this.leading,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final GlassActionButtonVariant variant;
  final bool enabled;
  final bool expand;
  final Widget? leading;
  final String? semanticLabel;

  bool get _isEnabled => enabled && onPressed != null;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isEnabled = _isEnabled;

    final Color labelColor = switch (variant) {
      GlassActionButtonVariant.primary => tokens.activeIcon,
      GlassActionButtonVariant.secondary => tokens.activeIcon,
      GlassActionButtonVariant.destructive => tokens.destructive,
    };

    final style = switch (variant) {
      GlassActionButtonVariant.primary => GlassButtonStyle.prominent,
      GlassActionButtonVariant.secondary => GlassButtonStyle.filled,
      GlassActionButtonVariant.destructive => GlassButtonStyle.filled,
    };

    Widget buildButton({double? width}) {
      return GlassButton.custom(
        useOwnLayer: true,
        quality: AppLiquidGlass.effectiveQuality,
        settings: tokens.isDark ? AppLiquidGlass.darkChrome : null,
        enabled: isEnabled,
        onTap: onPressed ?? () {},
        style: style,
        height: tokens.buttonHeight,
        width: width,
        shape: LiquidRoundedSuperellipse(
          borderRadius: tokens.buttonCornerRadius,
        ),
        glowColor: variant == GlassActionButtonVariant.destructive
            ? tokens.destructive.withValues(alpha: 0.35)
            : null,
        label: semanticLabel ?? label,
        child: Opacity(
          opacity: isEnabled ? 1 : tokens.disabledOpacity,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: tokens.buttonHorizontalPadding,
            ),
            child: Row(
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[
                  IconTheme(
                    data: IconThemeData(
                      color: labelColor,
                      size: tokens.buttonLabelSize,
                    ),
                    child: leading!,
                  ),
                  SizedBox(width: 8 * tokens.scale),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      color: labelColor,
                      fontSize: tokens.buttonLabelSize,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (expand) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final width =
              constraints.maxWidth.isFinite ? constraints.maxWidth : null;
          return buildButton(width: width);
        },
      );
    }

    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: tokens.buttonMinWidth),
      child: buildButton(),
    );
  }
}
