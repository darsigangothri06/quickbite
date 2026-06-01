import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/sync_mutation.dart';
import 'package:quickbite/data/models/sync_mutation_status.dart';

class SyncRepository {
  SyncRepository(this._storage);

  final HiveStorage _storage;

  Future<void> enqueue(SyncMutation mutation) async {
    final box = _storage.getBox(HiveBoxes.syncQueue);
    await box.put(mutation.id, mutation);
  }

  List<SyncMutation> getPending() {
    final box = _storage.getBox(HiveBoxes.syncQueue);
    return box.values
        .whereType<SyncMutation>()
        .where((m) => m.status == SyncMutationStatus.pending)
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> markComplete(String id) async {
    final box = _storage.getBox(HiveBoxes.syncQueue);
    final v = box.get(id);
    if (v is SyncMutation) {
      await box.put(
        id,
        v.copyWith(status: SyncMutationStatus.completed),
      );
    }
  }

  Future<void> markFailed(String id) async {
    final box = _storage.getBox(HiveBoxes.syncQueue);
    final v = box.get(id);
    if (v is SyncMutation) {
      await box.put(
        id,
        v.copyWith(
          retryCount: v.retryCount + 1,
          status: SyncMutationStatus.failed,
        ),
      );
    }
  }
}
