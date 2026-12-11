import 'package:dating_app/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses development defaults when no dart-defines are provided', () {
    final config = AppConfig.fromEnvironment();

    expect(config.appName, 'Dating App');
    expect(config.environment, 'development');
    expect(config.isProduction, isFalse);
    expect(config.apiBaseUrl, isEmpty);
  });
}
