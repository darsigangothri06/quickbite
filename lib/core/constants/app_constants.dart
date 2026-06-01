abstract final class AppConstants {
  static const String appName = 'QuickBite';

  static const int minSimulatedLatencyMs = 200;
  static const int maxSimulatedLatencyMs = 800;

  static const double simulatedErrorRate = 0.05;

  static const int syncIntervalSeconds = 30;

  static const Duration debounceDuration = Duration(milliseconds: 300);

  static const int maxTelemetryEvents = 500;

  static const double taxRate = 0.08;

  static const int maxSyncRetries = 3;
}
