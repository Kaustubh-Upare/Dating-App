import 'package:dating_app/core/mock/sample_data.dart';
import 'package:dating_app/core/mock/sample_ui.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_avatar.dart';
import 'package:dating_app/core/widgets/app_button.dart';
import 'package:dating_app/core/widgets/app_card.dart';
import 'package:dating_app/core/widgets/fade_slide_in.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static const _settings = <({IconData icon, String label})>[
    (icon: Icons.edit_outlined, label: 'Edit profile'),
    (icon: Icons.lock_outline, label: 'Privacy'),
    (icon: Icons.notifications_none, label: 'Notifications'),
    (icon: Icons.block, label: 'Blocked accounts'),
    (icon: Icons.delete_outline, label: 'Delete account'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profile = sampleOwnProfile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: const [SampleDataBadge()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          FadeSlideIn(
            child: AppCard(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primary,
                          theme.colorScheme.tertiary,
                        ],
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.surface,
                      ),
                      child: AppAvatar(name: profile.name, size: 96),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    '${profile.name}, ${profile.age}',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.place_outlined,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        profile.distanceLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    profile.bio,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton.secondary(
                    label: 'Edit profile',
                    icon: Icons.edit_outlined,
                    onPressed: () =>
                        showSampleNotice(context, 'Profile editing'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FadeSlideIn(
            delay: const Duration(milliseconds: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.xs),
                  child: Text('Settings', style: theme.textTheme.titleMedium),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final (index, item) in _settings.indexed) ...[
                        if (index > 0) const Divider(indent: AppSpacing.md),
                        ListTile(
                          leading: Icon(
                            item.icon,
                            color: item.label == 'Delete account'
                                ? theme.colorScheme.error
                                : null,
                          ),
                          title: Text(item.label),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => showSampleNotice(context, item.label),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FadeSlideIn(
            delay: const Duration(milliseconds: 140),
            child: AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Sign out'),
                onTap: () {
                  ref.read(authControllerProvider.notifier).signOut();
                },
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FadeSlideIn(
            delay: const Duration(milliseconds: 200),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                'Placeholder profile. Your real details will come from the '
                'backend once authentication and profiles are implemented.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onTertiaryContainer,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
