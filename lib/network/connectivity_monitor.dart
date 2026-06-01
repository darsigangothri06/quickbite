import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

enum ConnectivityStatus { online, offline, slow }

class ConnectivityMonitor {
  ConnectivityMonitor() {
    _subscription = Connectivity().onConnectivityChanged.listen(_onChanged);
  }

  final _controller = StreamController<ConnectivityStatus>.broadcast();
  ConnectivityStatus _status = ConnectivityStatus.online;
  bool _manualOverride = false;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  Stream<ConnectivityStatus> get statusStream => _controller.stream;
  ConnectivityStatus get status => _status;
  bool get isOnline => _status != ConnectivityStatus.offline;

  void _onChanged(List<ConnectivityResult> results) {
    if (_manualOverride) return;
    final newStatus = _mapResults(results);
    if (newStatus != _status) {
      _status = newStatus;
      _controller.add(_status);
    }
  }

  /// Maps platform connectivity to [online], [offline], or [slow] (degraded link).
  ConnectivityStatus _mapResults(List<ConnectivityResult> results) {
    if (results.isEmpty) {
      return ConnectivityStatus.offline;
    }
    if (results.every((r) => r == ConnectivityResult.none)) {
      return ConnectivityStatus.offline;
    }

    final active = results.where((r) => r != ConnectivityResult.none).toList();
    if (active.isEmpty) {
      return ConnectivityStatus.offline;
    }

    final hasFastConnection = active.any(
      (r) =>
          r == ConnectivityResult.wifi ||
          r == ConnectivityResult.ethernet ||
          r == ConnectivityResult.vpn,
    );
    if (hasFastConnection) {
      return ConnectivityStatus.online;
    }

    final hasDegraded = active.any(
      (r) =>
          r == ConnectivityResult.mobile ||
          r == ConnectivityResult.satellite,
    );
    if (hasDegraded) {
      return ConnectivityStatus.slow;
    }

    return ConnectivityStatus.online;
  }

  void toggle() {
    _manualOverride = true;
    _status = _status == ConnectivityStatus.offline
        ? ConnectivityStatus.online
        : ConnectivityStatus.offline;
    _controller.add(_status);
  }

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
