import 'package:freezed_annotation/freezed_annotation.dart';

import 'sync_mutation_status.dart';

part 'sync_mutation.freezed.dart';

@freezed
class SyncMutation with _$SyncMutation {
  const factory SyncMutation({
    required String id,
    required String type,
    required Map<String, dynamic> payload,
    required DateTime createdAt,
    @Default(0) int retryCount,
    required SyncMutationStatus status,
  }) = _SyncMutation;
}
