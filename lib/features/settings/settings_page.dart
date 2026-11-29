import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/glass_tokens.dart';
import '../../core/widgets/appearance_mode_control.dart';
import '../../core/widgets/glass/glass_action_button.dart';
import '../../core/widgets/glass/glass_busy_indicator.dart';
import '../../core/widgets/glass/glass_overlays.dart';
import '../../core/widgets/glass/glass_page_app_bar.dart';
import '../../core/widgets/glass/glass_panel.dart';
import '../../core/widgets/glass/glass_responsive_body.dart';
import '../../core/widgets/glass/glass_section_header.dart';
import '../../core/widgets/glass/glass_slider_row.dart';
import '../../core/widgets/glass/glass_status_chip.dart';
import '../../core/widgets/glass/glass_status_view.dart';
import '../../core/widgets/glass/glass_switch_row.dart';

/// Matches [pubspec.yaml] version — update when releasing.
const _appVersion = '1.0.0';

/// App settings — Appearance is interactive; Components demos show reusable glass kit.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    this.onBack,
  });

  /// Called when the leading back button is pressed inside a tab shell.
  /// Falls back to [Navigator.maybePop] when null.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final horizontalPad = tokens.pageHorizontalPadding;
    final sectionGap = tokens.isCompact ? 16.0 : 20.0;
    final bottomPad = tokens.isExpanded ? 48.0 : 120.0;

    return ColoredBox(
      color: tokens.scaffoldBackground,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            GlassPageAppBar(
              title: 'Settings',
              onBack: onBack,
            ),
            Expanded(
              child: GlassResponsiveBody(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPad,
                    12 * tokens.scale,
                    horizontalPad,
                    bottomPad * tokens.scale,
                  ),
                  children: [
                    const GlassSectionHeader(label: 'Appearance'),
                    SizedBox(height: 10 * tokens.scale),
                    Text(
                      'Theme',
                      style: textTheme.bodyMedium?.copyWith(
                        color: tokens.inactiveIcon,
                      ),
                    ),
                    SizedBox(height: 8 * tokens.scale),
                    const AppearanceModeControl(),
                    SizedBox(height: sectionGap * tokens.scale),
                    const GlassSectionHeader(label: 'Components'),
                    SizedBox(height: 10 * tokens.scale),
                    GlassGroupedSection(
                      margin: EdgeInsets.zero,
                      surfaceStyle: GlassSurfaceStyle.solid,
                      children: const [
                        GlassSliderRow(
                          label: 'Example Slider',
                          showTopDivider: false,
                          showBottomDivider: false,
                        ),
                        GlassSwitchRow(
                          label: 'Example Button',
                          showTopDivider: false,
                          showBottomDivider: false,
                        ),
                      ],
                    ),
                    SizedBox(height: sectionGap * tokens.scale),
                    const _KitButtonsDemo(),
                    SizedBox(height: sectionGap * tokens.scale),
                    GlassPanel(
                      child: Text(
                        'GlassPanel — content surface',
                        style: textTheme.bodyLarge?.copyWith(
                          color: tokens.activeIcon,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    SizedBox(height: sectionGap * tokens.scale),
                    const _KitChipsDemo(),
                    SizedBox(height: sectionGap * tokens.scale),
                    const Center(
                      child: GlassBusyIndicator(
                        value: 0.65,
                        semanticLabel: 'Loading',
                      ),
                    ),
                    SizedBox(height: sectionGap * tokens.scale),
                    _KitStatusDemo(
                      wide: !tokens.isCompact,
                    ),
                    SizedBox(height: 28 * tokens.scale),
                    const GlassSectionHeader(label: 'About'),
                    SizedBox(height: 10 * tokens.scale),
                    GlassGroupedSection(
                      margin: EdgeInsets.zero,
                      surfaceStyle: GlassSurfaceStyle.solid,
                      children: [
                        GlassListTile(
                          title: Text(
                            'App version',
                            style: textTheme.bodyLarge?.copyWith(
                              color: tokens.activeIcon,
                            ),
                          ),
                          trailing: Text(
                            _appVersion,
                            style: textTheme.bodyLarge?.copyWith(
                              color: tokens.inactiveIcon,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KitButtonsDemo extends StatelessWidget {
  const _KitButtonsDemo();

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    final gap = 10 * tokens.scale;

    final primary = GlassActionButton(
      label: 'Primary',
      expand: true,
      onPressed: () {
        AppGlassOverlays.showToast(context, message: 'Primary');
      },
    );
    final secondary = GlassActionButton(
      label: 'Secondary',
      variant: GlassActionButtonVariant.secondary,
      expand: true,
      onPressed: () {
        AppGlassOverlays.showToast(context, message: 'Secondary');
      },
    );
    final destructive = GlassActionButton(
      label: 'Destructive',
      variant: GlassActionButtonVariant.destructive,
      expand: true,
      onPressed: () {
        AppGlassOverlays.showToast(context, message: 'Destructive');
      },
    );

    if (tokens.isCompact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          primary,
          SizedBox(height: gap),
          secondary,
          SizedBox(height: gap),
          destructive,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: primary),
            SizedBox(width: gap),
            Expanded(child: secondary),
          ],
        ),
        SizedBox(height: gap),
        destructive,
      ],
    );
  }
}

class _KitChipsDemo extends StatefulWidget {
  const _KitChipsDemo();

  @override
  State<_KitChipsDemo> createState() => _KitChipsDemoState();
}

class _KitChipsDemoState extends State<_KitChipsDemo> {
  bool _filterOn = true;

  @override
  Widget build(BuildContext context) {
    final tokens = GlassTokens.of(context);
    return Wrap(
      spacing: 8 * tokens.scale,
      runSpacing: 8 * tokens.scale,
      children: [
        GlassStatusChip(
          label: 'Selected',
          selected: _filterOn,
          onSelected: (next) => setState(() => _filterOn = next),
        ),
        const GlassStatusChip(label: 'Idle'),
        GlassStatusChip(
          label: 'Removable',
          onDeleted: () {
            AppGlassOverlays.showToast(context, message: 'Removed');
          },
        ),
      ],
    );
  }
}

class _KitStatusDemo extends StatelessWidget {
  const _KitStatusDemo({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final empty = GlassStatusView.empty(
      title: 'Nothing here',
      message: 'Empty-state layout for any screen.',
      actionLabel: 'Refresh',
      onAction: () {
        AppGlassOverlays.showToast(context, message: 'Refresh');
      },
    );
    final error = GlassStatusView.error(
      title: 'Something went wrong',
      message: 'Error-state layout with optional retry.',
      actionLabel: 'Try again',
      onAction: () {
        AppGlassOverlays.showToast(context, message: 'Retry');
      },
    );

    if (!wide) {
      return Column(
        children: [empty, error],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: empty),
        Expanded(child: error),
      ],
    );
  }
}
