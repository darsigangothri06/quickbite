import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/network/connectivity_monitor.dart';
import 'package:quickbite/providers/app_providers.dart';
import 'package:quickbite/providers/connectivity_provider.dart';
import 'package:quickbite/providers/sync_status_provider.dart';
import 'package:quickbite/services/sync_daemon.dart';

class OfflineBanner extends ConsumerStatefulWidget {
  const OfflineBanner({super.key});

  @override
  ConsumerState<OfflineBanner> createState() => _OfflineBannerState();
}

class _OfflineBannerState extends ConsumerState<OfflineBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _wasOffline = false;
  bool _showingReconnected = false;
  Timer? _reconnectHideTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _handleConnectivity(ref.read(connectivityMonitorProvider).status);
    });
  }

  @override
  void dispose() {
    _reconnectHideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _handleConnectivity(ConnectivityStatus status) {
    final isOffline = status == ConnectivityStatus.offline;
    if (isOffline) {
      _reconnectHideTimer?.cancel();
      if (!_wasOffline || _showingReconnected) {
        setState(() {
          _wasOffline = true;
          _showingReconnected = false;
        });
      }
      _controller.forward();
    } else if (_wasOffline) {
      _reconnectHideTimer?.cancel();
      setState(() {
        _wasOffline = false;
        _showingReconnected = true;
      });
      _reconnectHideTimer = Timer(const Duration(seconds: 3), () {
        if (!mounted || !_showingReconnected) return;
        setState(() => _showingReconnected = false);
        _controller.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(connectivityProvider, (previous, next) {
      next.whenOrNull(data: _handleConnectivity);
    });

    final syncAsync = ref.watch(syncStatusProvider);
    final pendingCount = syncAsync.valueOrNull?.pendingCount ?? 0;
    final isSyncing = syncAsync.valueOrNull?.state == SyncState.syncing;

    String bannerText;
    if (_showingReconnected) {
      bannerText = isSyncing ? 'Back online — syncing $pendingCount changes...' : 'Back online';
    } else {
      bannerText = pendingCount > 0
          ? 'No internet connection · $pendingCount pending'
          : 'No internet connection';
    }

    return SizeTransition(
      sizeFactor: _controller,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        color: _showingReconnected ? AppColors.success : AppColors.error,
        child: Text(
          bannerText,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
