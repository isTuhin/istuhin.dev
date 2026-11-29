import 'dart:math' as math;

import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/glass_tokens.dart';
import '../../theme/liquid_glass_chrome.dart';

/// Compact status / filter chip over package [GlassChip].
///
/// Selected state matches bottom-nav selection: clear dark glass + soft
/// [GlassTokens.selectionPill] underlay and neon [GlassTokens.selectedIcon]
/// label/icon — not a green-tinted fill.
class GlassStatusChip extends StatelessWidget {
  const GlassStatusChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.onDeleted,
    this.leading,
    this.enabled = true,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final VoidCallback? onDeleted;
  final Widget? leading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isInteractive = enabled && (onSelected != null || onDeleted != null);
    final verticalPad = math.max(
      0.0,
      (tokens.chipHeight - tokens.chipLabelSize) / 2,
    );
    final accent = tokens.selectedIcon;
    final contentColor = selected ? accent : tokens.activeIcon;
    final iconColor = selected ? accent : tokens.inactiveIcon;

    // GlassChip disables its glass platter when both onTap and onDeleted are
    // null — display-only chips (Idle) need a no-op tap so the container stays
    // visible on light backgrounds.
    final VoidCallback? resolvedTap = !enabled
        ? null
        : onSelected != null
            ? () => onSelected!(!selected)
            : onDeleted != null
                ? null
                : () {};

    return Opacity(
      opacity: enabled ? 1 : tokens.disabledOpacity,
      child: GlassChip(
        useOwnLayer: true,
        quality: AppLiquidGlass.effectiveQuality,
        settings: tokens.isDark ? AppLiquidGlass.darkChrome : null,
        label: label,
        selected: selected,
        // Transparent — green belongs on the label only (nav / Appearance style).
        selectedColor: const Color(0x00000000),
        icon: leading,
        iconSize: tokens.chipIconSize,
        iconColor: iconColor,
        deleteIconSize: tokens.chipIconSize,
        padding: EdgeInsets.symmetric(
          horizontal: tokens.chipHorizontalPadding,
          vertical: verticalPad,
        ),
        labelStyle: textTheme.labelLarge?.copyWith(
          color: contentColor,
          fontSize: tokens.chipLabelSize,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          decoration: TextDecoration.none,
        ),
        onTap: resolvedTap,
        onDeleted: enabled ? onDeleted : null,
        interactionScale: isInteractive ? 1.03 : 1.0,
        stretch: isInteractive ? 0.3 : 0,
        glowRadius: selected ? 0.55 : 0.8,
      ),
    );
  }
}
