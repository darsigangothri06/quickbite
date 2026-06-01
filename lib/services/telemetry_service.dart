import 'package:hive/hive.dart';
import 'package:quickbite/core/constants/app_constants.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';

class TelemetryService {
  Box<dynamic> get _box => Hive.box<dynamic>(HiveBoxes.telemetry);

  void track(String event, [Map<String, dynamic> properties = const {}]) {
    final entry = {
      'event': event,
      'properties': properties,
      'timestamp': DateTime.now().toIso8601String(),
    };

    _box.add(entry);

    // Ring buffer: keep last N events
    if (_box.length > AppConstants.maxTelemetryEvents) {
      final excess = _box.length - AppConstants.maxTelemetryEvents;
      for (var i = 0; i < excess; i++) {
        _box.deleteAt(0);
      }
    }
  }

  List<Map<String, dynamic>> getEvents() =>
      _box.values.cast<Map<dynamic, dynamic>>().map((e) {
        return e.map((k, v) => MapEntry(k.toString(), v));
      }).toList();

  Future<void> clear() => _box.clear();
}
