import 'dart:async';
import 'dart:math';

import 'package:quickbite/core/constants/app_constants.dart';
import 'package:quickbite/data/models/sync_mutation_status.dart';
import 'package:quickbite/data/repositories/sync_repository.dart';
import 'package:quickbite/network/connectivity_monitor.dart';
import 'package:quickbite/network/in_memory_api_client.dart';

enum SyncState { idle, syncing, error }

class SyncStatus {
  final SyncState state;
  final int pendingCount;

  const SyncStatus({required this.state, required this.pendingCount});

  static const idle = SyncStatus(state: SyncState.idle, pendingCount: 0);
}

class SyncDaemon {
  final SyncRepository _syncRepo;
  final InMemoryApiClient _apiClient;
  final ConnectivityMonitor _connectivity;

  Timer? _periodicTimer;
  StreamSubscription<ConnectivityStatus>? _connectivitySub;
  final _statusController = StreamController<SyncStatus>.broadcast();
  bool _processing = false;

  SyncDaemon(this._syncRepo, this._apiClient, this._connectivity);

  Stream<SyncStatus> get statusStream => _statusController.stream;

  void start() {
    _periodicTimer = Timer.periodic(
      const Duration(seconds: AppConstants.syncIntervalSeconds),
      (_) => processQueue(),
    );
    _connectivitySub = _connectivity.statusStream.listen((status) {
      if (status != ConnectivityStatus.offline) processQueue();
    });
  }

  Future<void> processQueue() async {
    if (_processing || !_connectivity.isOnline) return;
    _processing = true;

    final pending = _syncRepo.getPending();
    _statusController.add(
      SyncStatus(state: SyncState.syncing, pendingCount: pending.length),
    );

    for (final mutation in pending) {
      try {
        // Simulate processing via API client
        await _apiClient.fetchRestaurants();
        await _syncRepo.markComplete(mutation.id);
      } catch (_) {
        if (mutation.retryCount >= AppConstants.maxSyncRetries) {
          await _syncRepo.markFailed(mutation.id);
        } else {
          // Exponential backoff delay
          final backoff = Duration(
            milliseconds: min(
              1000 * pow(2, mutation.retryCount).toInt(),
              30000,
            ),
          );
          await Future<void>.delayed(backoff);
          await _syncRepo.markFailed(mutation.id);
        }
      }
    }

    final remaining = _syncRepo
        .getPending()
        .where((m) => m.status == SyncMutationStatus.pending)
        .length;

    _statusController.add(
      SyncStatus(
        state: remaining > 0 ? SyncState.error : SyncState.idle,
        pendingCount: remaining,
      ),
    );
    _processing = false;
  }

  void dispose() {
    _periodicTimer?.cancel();
    _connectivitySub?.cancel();
    _statusController.close();
  }
}
