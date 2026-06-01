// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Restaurant {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  int get deliveryTimeMinutes => throw _privateConstructorUsedError;
  double get deliveryFee => throw _privateConstructorUsedError;
  List<String> get cuisineTypes => throw _privateConstructorUsedError;
  bool get isOpen =>
      throw _privateConstructorUsedError; // TODO: Compute from GPS in future
  double get distance => throw _privateConstructorUsedError;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RestaurantCopyWith<Restaurant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantCopyWith<$Res> {
  factory $RestaurantCopyWith(
    Restaurant value,
    $Res Function(Restaurant) then,
  ) = _$RestaurantCopyWithImpl<$Res, Restaurant>;
  @useResult
  $Res call({
    String id,
    String name,
    String imageUrl,
    double rating,
    int deliveryTimeMinutes,
    double deliveryFee,
    List<String> cuisineTypes,
    bool isOpen,
    double distance,
  });
}

/// @nodoc
class _$RestaurantCopyWithImpl<$Res, $Val extends Restaurant>
    implements $RestaurantCopyWith<$Res> {
  _$RestaurantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? rating = null,
    Object? deliveryTimeMinutes = null,
    Object? deliveryFee = null,
    Object? cuisineTypes = null,
    Object? isOpen = null,
    Object? distance = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            imageUrl: null == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double,
            deliveryTimeMinutes: null == deliveryTimeMinutes
                ? _value.deliveryTimeMinutes
                : deliveryTimeMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            deliveryFee: null == deliveryFee
                ? _value.deliveryFee
                : deliveryFee // ignore: cast_nullable_to_non_nullable
                      as double,
            cuisineTypes: null == cuisineTypes
                ? _value.cuisineTypes
                : cuisineTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isOpen: null == isOpen
                ? _value.isOpen
                : isOpen // ignore: cast_nullable_to_non_nullable
                      as bool,
            distance: null == distance
                ? _value.distance
                : distance // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RestaurantImplCopyWith<$Res>
    implements $RestaurantCopyWith<$Res> {
  factory _$$RestaurantImplCopyWith(
    _$RestaurantImpl value,
    $Res Function(_$RestaurantImpl) then,
  ) = __$$RestaurantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String imageUrl,
    double rating,
    int deliveryTimeMinutes,
    double deliveryFee,
    List<String> cuisineTypes,
    bool isOpen,
    double distance,
  });
}

/// @nodoc
class __$$RestaurantImplCopyWithImpl<$Res>
    extends _$RestaurantCopyWithImpl<$Res, _$RestaurantImpl>
    implements _$$RestaurantImplCopyWith<$Res> {
  __$$RestaurantImplCopyWithImpl(
    _$RestaurantImpl _value,
    $Res Function(_$RestaurantImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? rating = null,
    Object? deliveryTimeMinutes = null,
    Object? deliveryFee = null,
    Object? cuisineTypes = null,
    Object? isOpen = null,
    Object? distance = null,
  }) {
    return _then(
      _$RestaurantImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: null == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double,
        deliveryTimeMinutes: null == deliveryTimeMinutes
            ? _value.deliveryTimeMinutes
            : deliveryTimeMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        deliveryFee: null == deliveryFee
            ? _value.deliveryFee
            : deliveryFee // ignore: cast_nullable_to_non_nullable
                  as double,
        cuisineTypes: null == cuisineTypes
            ? _value._cuisineTypes
            : cuisineTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isOpen: null == isOpen
            ? _value.isOpen
            : isOpen // ignore: cast_nullable_to_non_nullable
                  as bool,
        distance: null == distance
            ? _value.distance
            : distance // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$RestaurantImpl implements _Restaurant {
  const _$RestaurantImpl({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTimeMinutes,
    required this.deliveryFee,
    required final List<String> cuisineTypes,
    required this.isOpen,
    required this.distance,
  }) : _cuisineTypes = cuisineTypes;

  @override
  final String id;
  @override
  final String name;
  @override
  final String imageUrl;
  @override
  final double rating;
  @override
  final int deliveryTimeMinutes;
  @override
  final double deliveryFee;
  final List<String> _cuisineTypes;
  @override
  List<String> get cuisineTypes {
    if (_cuisineTypes is EqualUnmodifiableListView) return _cuisineTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cuisineTypes);
  }

  @override
  final bool isOpen;
  // TODO: Compute from GPS in future
  @override
  final double distance;

  @override
  String toString() {
    return 'Restaurant(id: $id, name: $name, imageUrl: $imageUrl, rating: $rating, deliveryTimeMinutes: $deliveryTimeMinutes, deliveryFee: $deliveryFee, cuisineTypes: $cuisineTypes, isOpen: $isOpen, distance: $distance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.deliveryTimeMinutes, deliveryTimeMinutes) ||
                other.deliveryTimeMinutes == deliveryTimeMinutes) &&
            (identical(other.deliveryFee, deliveryFee) ||
                other.deliveryFee == deliveryFee) &&
            const DeepCollectionEquality().equals(
              other._cuisineTypes,
              _cuisineTypes,
            ) &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen) &&
            (identical(other.distance, distance) ||
                other.distance == distance));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    imageUrl,
    rating,
    deliveryTimeMinutes,
    deliveryFee,
    const DeepCollectionEquality().hash(_cuisineTypes),
    isOpen,
    distance,
  );

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      __$$RestaurantImplCopyWithImpl<_$RestaurantImpl>(this, _$identity);
}

abstract class _Restaurant implements Restaurant {
  const factory _Restaurant({
    required final String id,
    required final String name,
    required final String imageUrl,
    required final double rating,
    required final int deliveryTimeMinutes,
    required final double deliveryFee,
    required final List<String> cuisineTypes,
    required final bool isOpen,
    required final double distance,
  }) = _$RestaurantImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  String get imageUrl;
  @override
  double get rating;
  @override
  int get deliveryTimeMinutes;
  @override
  double get deliveryFee;
  @override
  List<String> get cuisineTypes;
  @override
  bool get isOpen; // TODO: Compute from GPS in future
  @override
  double get distance;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
