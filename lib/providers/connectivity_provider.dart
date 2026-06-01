import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/network/connectivity_monitor.dart';
import 'package:quickbite/providers/app_providers.dart';

Stream<ConnectivityStatus> _monitorStatusStreamWithSeed(
  ConnectivityMonitor monitor,
) async* {
  yield monitor.status;
  yield* monitor.statusStream;
}

final connectivityProvider = StreamProvider<ConnectivityStatus>((ref) {
  final monitor = ref.watch(connectivityMonitorProvider);
  return _monitorStatusStreamWithSeed(monitor);
});
