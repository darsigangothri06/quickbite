import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/providers/app_providers.dart';
import 'package:quickbite/services/sync_daemon.dart';

Stream<SyncStatus> _daemonStatusStreamWithSeed(SyncDaemon daemon) async* {
  yield SyncStatus.idle;
  yield* daemon.statusStream;
}

final syncStatusProvider = StreamProvider<SyncStatus>((ref) {
  final daemon = ref.watch(syncDaemonProvider);
  return _daemonStatusStreamWithSeed(daemon);
});
