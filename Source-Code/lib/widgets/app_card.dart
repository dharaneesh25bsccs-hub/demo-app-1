import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Visual surface tone variants for [AppCard].
enum AppCardTone {
  /// Default elevated white/dark card surface with subtle border.
  surface,

  /// Soft pastel sage highlight container.
  accent,

  /// Subtle cream/container grouping surface.
  muted,
}

/// Reusable rounded card enforcing MindfulMinutes borders and spacing.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = AppSpacing.cardPadding,
    this.tone = AppCardTone.surface,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final AppCardTone tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final (background, borderColor) = switch (tone) {
      AppCardTone.surface => (
          colorScheme.surfaceContainerLow,
          colorScheme.outlineVariant,
        ),
      AppCardTone.accent => (
          colorScheme.secondaryContainer,
          colorScheme.outline.withValues(alpha: 0.45),
        ),
      AppCardTone.muted => (
          colorScheme.surfaceContainer,
          Colors.transparent,
        ),
    };

    return Material(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.roundedLg,
        side: borderColor == Colors.transparent
            ? BorderSide.none
            : BorderSide(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
