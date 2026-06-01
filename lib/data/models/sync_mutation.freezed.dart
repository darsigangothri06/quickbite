// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_mutation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SyncMutation {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  Map<String, dynamic> get payload => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get retryCount => throw _privateConstructorUsedError;
  SyncMutationStatus get status => throw _privateConstructorUsedError;

  /// Create a copy of SyncMutation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SyncMutationCopyWith<SyncMutation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SyncMutationCopyWith<$Res> {
  factory $SyncMutationCopyWith(
    SyncMutation value,
    $Res Function(SyncMutation) then,
  ) = _$SyncMutationCopyWithImpl<$Res, SyncMutation>;
  @useResult
  $Res call({
    String id,
    String type,
    Map<String, dynamic> payload,
    DateTime createdAt,
    int retryCount,
    SyncMutationStatus status,
  });
}

/// @nodoc
class _$SyncMutationCopyWithImpl<$Res, $Val extends SyncMutation>
    implements $SyncMutationCopyWith<$Res> {
  _$SyncMutationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SyncMutation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? payload = null,
    Object? createdAt = null,
    Object? retryCount = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            payload: null == payload
                ? _value.payload
                : payload // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            retryCount: null == retryCount
                ? _value.retryCount
                : retryCount // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SyncMutationStatus,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SyncMutationImplCopyWith<$Res>
    implements $SyncMutationCopyWith<$Res> {
  factory _$$SyncMutationImplCopyWith(
    _$SyncMutationImpl value,
    $Res Function(_$SyncMutationImpl) then,
  ) = __$$SyncMutationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    Map<String, dynamic> payload,
    DateTime createdAt,
    int retryCount,
    SyncMutationStatus status,
  });
}

/// @nodoc
class __$$SyncMutationImplCopyWithImpl<$Res>
    extends _$SyncMutationCopyWithImpl<$Res, _$SyncMutationImpl>
    implements _$$SyncMutationImplCopyWith<$Res> {
  __$$SyncMutationImplCopyWithImpl(
    _$SyncMutationImpl _value,
    $Res Function(_$SyncMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SyncMutation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? payload = null,
    Object? createdAt = null,
    Object? retryCount = null,
    Object? status = null,
  }) {
    return _then(
      _$SyncMutationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        payload: null == payload
            ? _value._payload
            : payload // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        retryCount: null == retryCount
            ? _value.retryCount
            : retryCount // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SyncMutationStatus,
      ),
    );
  }
}

/// @nodoc

class _$SyncMutationImpl implements _SyncMutation {
  const _$SyncMutationImpl({
    required this.id,
    required this.type,
    required final Map<String, dynamic> payload,
    required this.createdAt,
    this.retryCount = 0,
    required this.status,
  }) : _payload = payload;

  @override
  final String id;
  @override
  final String type;
  final Map<String, dynamic> _payload;
  @override
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final int retryCount;
  @override
  final SyncMutationStatus status;

  @override
  String toString() {
    return 'SyncMutation(id: $id, type: $type, payload: $payload, createdAt: $createdAt, retryCount: $retryCount, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SyncMutationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._payload, _payload) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.retryCount, retryCount) ||
                other.retryCount == retryCount) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    const DeepCollectionEquality().hash(_payload),
    createdAt,
    retryCount,
    status,
  );

  /// Create a copy of SyncMutation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SyncMutationImplCopyWith<_$SyncMutationImpl> get copyWith =>
      __$$SyncMutationImplCopyWithImpl<_$SyncMutationImpl>(this, _$identity);
}

abstract class _SyncMutation implements SyncMutation {
  const factory _SyncMutation({
    required final String id,
    required final String type,
    required final Map<String, dynamic> payload,
    required final DateTime createdAt,
    final int retryCount,
    required final SyncMutationStatus status,
  }) = _$SyncMutationImpl;

  @override
  String get id;
  @override
  String get type;
  @override
  Map<String, dynamic> get payload;
  @override
  DateTime get createdAt;
  @override
  int get retryCount;
  @override
  SyncMutationStatus get status;

  /// Create a copy of SyncMutation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SyncMutationImplCopyWith<_$SyncMutationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
