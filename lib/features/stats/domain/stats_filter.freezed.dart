// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatsFilter {

 Map<String, dynamic> get fieldConditions; int? get dayOfWeek; int? get timeBucket;
/// Create a copy of StatsFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsFilterCopyWith<StatsFilter> get copyWith => _$StatsFilterCopyWithImpl<StatsFilter>(this as StatsFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsFilter&&const DeepCollectionEquality().equals(other.fieldConditions, fieldConditions)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.timeBucket, timeBucket) || other.timeBucket == timeBucket));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(fieldConditions),dayOfWeek,timeBucket);

@override
String toString() {
  return 'StatsFilter(fieldConditions: $fieldConditions, dayOfWeek: $dayOfWeek, timeBucket: $timeBucket)';
}


}

/// @nodoc
abstract mixin class $StatsFilterCopyWith<$Res>  {
  factory $StatsFilterCopyWith(StatsFilter value, $Res Function(StatsFilter) _then) = _$StatsFilterCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> fieldConditions, int? dayOfWeek, int? timeBucket
});




}
/// @nodoc
class _$StatsFilterCopyWithImpl<$Res>
    implements $StatsFilterCopyWith<$Res> {
  _$StatsFilterCopyWithImpl(this._self, this._then);

  final StatsFilter _self;
  final $Res Function(StatsFilter) _then;

/// Create a copy of StatsFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldConditions = null,Object? dayOfWeek = freezed,Object? timeBucket = freezed,}) {
  return _then(_self.copyWith(
fieldConditions: null == fieldConditions ? _self.fieldConditions : fieldConditions // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,timeBucket: freezed == timeBucket ? _self.timeBucket : timeBucket // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsFilter].
extension StatsFilterPatterns on StatsFilter {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsFilter() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsFilter value)  $default,){
final _that = this;
switch (_that) {
case _StatsFilter():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsFilter value)?  $default,){
final _that = this;
switch (_that) {
case _StatsFilter() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic> fieldConditions,  int? dayOfWeek,  int? timeBucket)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsFilter() when $default != null:
return $default(_that.fieldConditions,_that.dayOfWeek,_that.timeBucket);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic> fieldConditions,  int? dayOfWeek,  int? timeBucket)  $default,) {final _that = this;
switch (_that) {
case _StatsFilter():
return $default(_that.fieldConditions,_that.dayOfWeek,_that.timeBucket);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic> fieldConditions,  int? dayOfWeek,  int? timeBucket)?  $default,) {final _that = this;
switch (_that) {
case _StatsFilter() when $default != null:
return $default(_that.fieldConditions,_that.dayOfWeek,_that.timeBucket);case _:
  return null;

}
}

}

/// @nodoc


class _StatsFilter implements StatsFilter {
  const _StatsFilter({final  Map<String, dynamic> fieldConditions = const {}, this.dayOfWeek, this.timeBucket}): _fieldConditions = fieldConditions;
  

 final  Map<String, dynamic> _fieldConditions;
@override@JsonKey() Map<String, dynamic> get fieldConditions {
  if (_fieldConditions is EqualUnmodifiableMapView) return _fieldConditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldConditions);
}

@override final  int? dayOfWeek;
@override final  int? timeBucket;

/// Create a copy of StatsFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsFilterCopyWith<_StatsFilter> get copyWith => __$StatsFilterCopyWithImpl<_StatsFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsFilter&&const DeepCollectionEquality().equals(other._fieldConditions, _fieldConditions)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.timeBucket, timeBucket) || other.timeBucket == timeBucket));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_fieldConditions),dayOfWeek,timeBucket);

@override
String toString() {
  return 'StatsFilter(fieldConditions: $fieldConditions, dayOfWeek: $dayOfWeek, timeBucket: $timeBucket)';
}


}

/// @nodoc
abstract mixin class _$StatsFilterCopyWith<$Res> implements $StatsFilterCopyWith<$Res> {
  factory _$StatsFilterCopyWith(_StatsFilter value, $Res Function(_StatsFilter) _then) = __$StatsFilterCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> fieldConditions, int? dayOfWeek, int? timeBucket
});




}
/// @nodoc
class __$StatsFilterCopyWithImpl<$Res>
    implements _$StatsFilterCopyWith<$Res> {
  __$StatsFilterCopyWithImpl(this._self, this._then);

  final _StatsFilter _self;
  final $Res Function(_StatsFilter) _then;

/// Create a copy of StatsFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldConditions = null,Object? dayOfWeek = freezed,Object? timeBucket = freezed,}) {
  return _then(_StatsFilter(
fieldConditions: null == fieldConditions ? _self._fieldConditions : fieldConditions // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,timeBucket: freezed == timeBucket ? _self.timeBucket : timeBucket // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
