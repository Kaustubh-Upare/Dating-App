import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Marks screens that render temporary sample data so mock content is never
/// mistaken for a working feature.
class SampleDataBadge extends StatelessWidget {
  const SampleDataBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.md),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            'Sample data',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onTertiaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

void showSampleNotice(BuildContext context, String feature) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('Sample data only. $feature arrives in a later phase.'),
      ),
    );
}
