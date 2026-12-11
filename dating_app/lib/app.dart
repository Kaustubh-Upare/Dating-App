import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/config/app_config.dart';
import 'package:dating_app/core/router/app_router.dart';
import 'package:dating_app/core/theme/app_scroll_behavior.dart';
import 'package:dating_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DatingApp extends ConsumerWidget {
  const DatingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: !config.isProduction,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      themeAnimationDuration: AppMotion.slow,
      themeAnimationCurve: AppMotion.emphasized,
      scrollBehavior: const AppScrollBehavior(),
      routerConfig: router,
    );
  }
}
