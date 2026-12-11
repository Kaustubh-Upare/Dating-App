import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Compile-time configuration supplied with `--dart-define`.
final class AppConfig {
  const AppConfig({
    required this.appName,
    required this.environment,
    required this.apiBaseUrl,
  });

  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      appName: String.fromEnvironment('APP_NAME', defaultValue: 'Dating App'),
      environment: String.fromEnvironment(
        'APP_ENV',
        defaultValue: 'development',
      ),
      apiBaseUrl: String.fromEnvironment('API_BASE_URL'),
    );
  }

  final String appName;
  final String environment;
  final String apiBaseUrl;

  bool get isProduction => environment == 'production';
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);
