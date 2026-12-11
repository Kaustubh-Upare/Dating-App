import 'package:dating_app/core/mock/sample_data.dart';
import 'package:dating_app/core/mock/sample_ui.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_avatar.dart';
import 'package:dating_app/core/widgets/app_card.dart';
import 'package:dating_app/core/widgets/fade_slide_in.dart';
import 'package:material_ui/material_ui.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        actions: const [SampleDataBadge()],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: sampleMatches.length + 1,
        separatorBuilder: (_, index) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                '${sampleMatches.length} matches',
                style: theme.textTheme.titleMedium,
              ),
            );
          }

          final match = sampleMatches[index - 1];
          final delay = (index - 1) * 40 > 240 ? 240 : (index - 1) * 40;
          return FadeSlideIn(
            delay: Duration(milliseconds: delay),
            child: AppCard(
              onTap: () => showSampleNotice(context, 'Match details'),
              child: Row(
                children: [
                  AppAvatar(
                    name: match.name,
                    size: 56,
                    showOnlineDot: match.isOnline,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${match.name}, ${match.age}',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          match.matchedLabel,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
