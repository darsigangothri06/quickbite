import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/review.dart';

class ReviewRepository {
  ReviewRepository(this._storage);

  final HiveStorage _storage;

  List<Review> getByRestaurant(String restaurantId) {
    final box = _storage.getBox(HiveBoxes.reviews);
    return box.values
        .whereType<Review>()
        .where((r) => r.restaurantId == restaurantId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> submit(Review review) async {
    final box = _storage.getBox(HiveBoxes.reviews);
    await box.put(review.id, review);
  }
}
