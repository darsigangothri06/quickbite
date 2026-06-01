import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:quickbite/app.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/repositories/notification_repository.dart';
import 'package:quickbite/providers/app_providers.dart';
import 'package:quickbite/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final hiveStorage = HiveStorage();
  await hiveStorage.init();

  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final notificationService = NotificationService(
    flutterLocalNotificationsPlugin,
    NotificationRepository(hiveStorage),
  );
  await notificationService.init();

  runApp(
    ProviderScope(
      overrides: [
        hiveStorageProvider.overrideWithValue(hiveStorage),
        notificationServiceProvider.overrideWithValue(notificationService),
      ],
      child: const _AppBootstrap(),
    ),
  );
}

/// Eagerly reads the sync daemon so it starts its periodic timer.
class _AppBootstrap extends ConsumerWidget {
  const _AppBootstrap();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(syncDaemonProvider);
    return const QuickBiteApp();
  }
}
