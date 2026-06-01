// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customization_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CustomizationOption {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  CustomizationType get type => throw _privateConstructorUsedError;
  List<CustomizationChoice> get choices => throw _privateConstructorUsedError;

  /// Create a copy of CustomizationOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomizationOptionCopyWith<CustomizationOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomizationOptionCopyWith<$Res> {
  factory $CustomizationOptionCopyWith(
    CustomizationOption value,
    $Res Function(CustomizationOption) then,
  ) = _$CustomizationOptionCopyWithImpl<$Res, CustomizationOption>;
  @useResult
  $Res call({
    String id,
    String name,
    CustomizationType type,
    List<CustomizationChoice> choices,
  });
}

/// @nodoc
class _$CustomizationOptionCopyWithImpl<$Res, $Val extends CustomizationOption>
    implements $CustomizationOptionCopyWith<$Res> {
  _$CustomizationOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomizationOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? choices = null,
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
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as CustomizationType,
            choices: null == choices
                ? _value.choices
                : choices // ignore: cast_nullable_to_non_nullable
                      as List<CustomizationChoice>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomizationOptionImplCopyWith<$Res>
    implements $CustomizationOptionCopyWith<$Res> {
  factory _$$CustomizationOptionImplCopyWith(
    _$CustomizationOptionImpl value,
    $Res Function(_$CustomizationOptionImpl) then,
  ) = __$$CustomizationOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CustomizationType type,
    List<CustomizationChoice> choices,
  });
}

/// @nodoc
class __$$CustomizationOptionImplCopyWithImpl<$Res>
    extends _$CustomizationOptionCopyWithImpl<$Res, _$CustomizationOptionImpl>
    implements _$$CustomizationOptionImplCopyWith<$Res> {
  __$$CustomizationOptionImplCopyWithImpl(
    _$CustomizationOptionImpl _value,
    $Res Function(_$CustomizationOptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomizationOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? choices = null,
  }) {
    return _then(
      _$CustomizationOptionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CustomizationType,
        choices: null == choices
            ? _value._choices
            : choices // ignore: cast_nullable_to_non_nullable
                  as List<CustomizationChoice>,
      ),
    );
  }
}

/// @nodoc

class _$CustomizationOptionImpl implements _CustomizationOption {
  const _$CustomizationOptionImpl({
    required this.id,
    required this.name,
    required this.type,
    required final List<CustomizationChoice> choices,
  }) : _choices = choices;

  @override
  final String id;
  @override
  final String name;
  @override
  final CustomizationType type;
  final List<CustomizationChoice> _choices;
  @override
  List<CustomizationChoice> get choices {
    if (_choices is EqualUnmodifiableListView) return _choices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_choices);
  }

  @override
  String toString() {
    return 'CustomizationOption(id: $id, name: $name, type: $type, choices: $choices)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomizationOptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._choices, _choices));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    const DeepCollectionEquality().hash(_choices),
  );

  /// Create a copy of CustomizationOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomizationOptionImplCopyWith<_$CustomizationOptionImpl> get copyWith =>
      __$$CustomizationOptionImplCopyWithImpl<_$CustomizationOptionImpl>(
        this,
        _$identity,
      );
}

abstract class _CustomizationOption implements CustomizationOption {
  const factory _CustomizationOption({
    required final String id,
    required final String name,
    required final CustomizationType type,
    required final List<CustomizationChoice> choices,
  }) = _$CustomizationOptionImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  CustomizationType get type;
  @override
  List<CustomizationChoice> get choices;

  /// Create a copy of CustomizationOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomizationOptionImplCopyWith<_$CustomizationOptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
