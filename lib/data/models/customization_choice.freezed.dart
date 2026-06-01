// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customization_choice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CustomizationChoice {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get priceAdjustment => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;

  /// Create a copy of CustomizationChoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomizationChoiceCopyWith<CustomizationChoice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomizationChoiceCopyWith<$Res> {
  factory $CustomizationChoiceCopyWith(
    CustomizationChoice value,
    $Res Function(CustomizationChoice) then,
  ) = _$CustomizationChoiceCopyWithImpl<$Res, CustomizationChoice>;
  @useResult
  $Res call({String id, String name, double priceAdjustment, bool isDefault});
}

/// @nodoc
class _$CustomizationChoiceCopyWithImpl<$Res, $Val extends CustomizationChoice>
    implements $CustomizationChoiceCopyWith<$Res> {
  _$CustomizationChoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomizationChoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceAdjustment = null,
    Object? isDefault = null,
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
            priceAdjustment: null == priceAdjustment
                ? _value.priceAdjustment
                : priceAdjustment // ignore: cast_nullable_to_non_nullable
                      as double,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomizationChoiceImplCopyWith<$Res>
    implements $CustomizationChoiceCopyWith<$Res> {
  factory _$$CustomizationChoiceImplCopyWith(
    _$CustomizationChoiceImpl value,
    $Res Function(_$CustomizationChoiceImpl) then,
  ) = __$$CustomizationChoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, double priceAdjustment, bool isDefault});
}

/// @nodoc
class __$$CustomizationChoiceImplCopyWithImpl<$Res>
    extends _$CustomizationChoiceCopyWithImpl<$Res, _$CustomizationChoiceImpl>
    implements _$$CustomizationChoiceImplCopyWith<$Res> {
  __$$CustomizationChoiceImplCopyWithImpl(
    _$CustomizationChoiceImpl _value,
    $Res Function(_$CustomizationChoiceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomizationChoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceAdjustment = null,
    Object? isDefault = null,
  }) {
    return _then(
      _$CustomizationChoiceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        priceAdjustment: null == priceAdjustment
            ? _value.priceAdjustment
            : priceAdjustment // ignore: cast_nullable_to_non_nullable
                  as double,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$CustomizationChoiceImpl implements _CustomizationChoice {
  const _$CustomizationChoiceImpl({
    required this.id,
    required this.name,
    required this.priceAdjustment,
    required this.isDefault,
  });

  @override
  final String id;
  @override
  final String name;
  @override
  final double priceAdjustment;
  @override
  final bool isDefault;

  @override
  String toString() {
    return 'CustomizationChoice(id: $id, name: $name, priceAdjustment: $priceAdjustment, isDefault: $isDefault)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomizationChoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.priceAdjustment, priceAdjustment) ||
                other.priceAdjustment == priceAdjustment) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, priceAdjustment, isDefault);

  /// Create a copy of CustomizationChoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomizationChoiceImplCopyWith<_$CustomizationChoiceImpl> get copyWith =>
      __$$CustomizationChoiceImplCopyWithImpl<_$CustomizationChoiceImpl>(
        this,
        _$identity,
      );
}

abstract class _CustomizationChoice implements CustomizationChoice {
  const factory _CustomizationChoice({
    required final String id,
    required final String name,
    required final double priceAdjustment,
    required final bool isDefault,
  }) = _$CustomizationChoiceImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  double get priceAdjustment;
  @override
  bool get isDefault;

  /// Create a copy of CustomizationChoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomizationChoiceImplCopyWith<_$CustomizationChoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
