import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

import '../../theme/glass_tokens.dart';
import 'glass_action_button.dart';

/// Kind of placeholder content for [GlassStatusView].
enum GlassStatusKind {
  /// No data / empty list.
  empty,

  /// Failed load or recoverable error.
  error,
}

/// Centered empty / error placeholder with optional retry CTA.
///
/// Callers supply [title] (and optional [message] / action). No dummy copy.
class GlassStatusView extends StatelessWidget {
  const GlassStatusView({
    super.key,
    required this.kind,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  /// Convenience empty state.
  const GlassStatusView.empty({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  }) : kind = GlassStatusKind.empty;

  /// Convenience error state.
  const GlassStatusView.error({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  }) : kind = GlassStatusKind.error;

  final GlassStatusKind kind;
  final String title;
  final String? message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  IconData get _defaultIcon => switch (kind) {
        GlassStatusKind.empty => CupertinoIcons.tray,
        GlassStatusKind.error => CupertinoIcons.exclamationmark_triangle,
      };

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final iconColor = switch (kind) {
      GlassStatusKind.empty => tokens.inactiveIcon,
      GlassStatusKind.error => tokens.destructive,
    };
    final showAction = onAction != null &&
        actionLabel != null &&
        actionLabel!.trim().isNotEmpty;

    return Semantics(
      container: true,
      label: [
        title,
        if (message != null && message!.trim().isNotEmpty) message!,
      ].join('. '),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.pageHorizontalPadding,
          vertical: tokens.statusVerticalSpacing * 2,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon ?? _defaultIcon,
              size: tokens.statusIconSize,
              color: iconColor,
            ),
            SizedBox(height: tokens.statusVerticalSpacing),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                color: tokens.activeIcon,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none,
              ),
            ),
            if (message != null && message!.trim().isNotEmpty) ...[
              SizedBox(height: tokens.statusVerticalSpacing * 0.5),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: tokens.inactiveIcon,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
            if (showAction) ...[
              SizedBox(height: tokens.statusVerticalSpacing * 1.5),
              GlassActionButton(
                label: actionLabel!,
                onPressed: onAction,
                variant: kind == GlassStatusKind.error
                    ? GlassActionButtonVariant.secondary
                    : GlassActionButtonVariant.primary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
