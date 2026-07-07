// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatsResult {

 int get matchedCount; int get seatedCount; double? get probability;
/// Create a copy of StatsResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsResultCopyWith<StatsResult> get copyWith => _$StatsResultCopyWithImpl<StatsResult>(this as StatsResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsResult&&(identical(other.matchedCount, matchedCount) || other.matchedCount == matchedCount)&&(identical(other.seatedCount, seatedCount) || other.seatedCount == seatedCount)&&(identical(other.probability, probability) || other.probability == probability));
}


@override
int get hashCode => Object.hash(runtimeType,matchedCount,seatedCount,probability);

@override
String toString() {
  return 'StatsResult(matchedCount: $matchedCount, seatedCount: $seatedCount, probability: $probability)';
}


}

/// @nodoc
abstract mixin class $StatsResultCopyWith<$Res>  {
  factory $StatsResultCopyWith(StatsResult value, $Res Function(StatsResult) _then) = _$StatsResultCopyWithImpl;
@useResult
$Res call({
 int matchedCount, int seatedCount, double? probability
});




}
/// @nodoc
class _$StatsResultCopyWithImpl<$Res>
    implements $StatsResultCopyWith<$Res> {
  _$StatsResultCopyWithImpl(this._self, this._then);

  final StatsResult _self;
  final $Res Function(StatsResult) _then;

/// Create a copy of StatsResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? matchedCount = null,Object? seatedCount = null,Object? probability = freezed,}) {
  return _then(_self.copyWith(
matchedCount: null == matchedCount ? _self.matchedCount : matchedCount // ignore: cast_nullable_to_non_nullable
as int,seatedCount: null == seatedCount ? _self.seatedCount : seatedCount // ignore: cast_nullable_to_non_nullable
as int,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsResult].
extension StatsResultPatterns on StatsResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsResult value)  $default,){
final _that = this;
switch (_that) {
case _StatsResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsResult value)?  $default,){
final _that = this;
switch (_that) {
case _StatsResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int matchedCount,  int seatedCount,  double? probability)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsResult() when $default != null:
return $default(_that.matchedCount,_that.seatedCount,_that.probability);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int matchedCount,  int seatedCount,  double? probability)  $default,) {final _that = this;
switch (_that) {
case _StatsResult():
return $default(_that.matchedCount,_that.seatedCount,_that.probability);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int matchedCount,  int seatedCount,  double? probability)?  $default,) {final _that = this;
switch (_that) {
case _StatsResult() when $default != null:
return $default(_that.matchedCount,_that.seatedCount,_that.probability);case _:
  return null;

}
}

}

/// @nodoc


class _StatsResult implements StatsResult {
  const _StatsResult({required this.matchedCount, required this.seatedCount, this.probability});
  

@override final  int matchedCount;
@override final  int seatedCount;
@override final  double? probability;

/// Create a copy of StatsResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsResultCopyWith<_StatsResult> get copyWith => __$StatsResultCopyWithImpl<_StatsResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsResult&&(identical(other.matchedCount, matchedCount) || other.matchedCount == matchedCount)&&(identical(other.seatedCount, seatedCount) || other.seatedCount == seatedCount)&&(identical(other.probability, probability) || other.probability == probability));
}


@override
int get hashCode => Object.hash(runtimeType,matchedCount,seatedCount,probability);

@override
String toString() {
  return 'StatsResult(matchedCount: $matchedCount, seatedCount: $seatedCount, probability: $probability)';
}


}

/// @nodoc
abstract mixin class _$StatsResultCopyWith<$Res> implements $StatsResultCopyWith<$Res> {
  factory _$StatsResultCopyWith(_StatsResult value, $Res Function(_StatsResult) _then) = __$StatsResultCopyWithImpl;
@override @useResult
$Res call({
 int matchedCount, int seatedCount, double? probability
});




}
/// @nodoc
class __$StatsResultCopyWithImpl<$Res>
    implements _$StatsResultCopyWith<$Res> {
  __$StatsResultCopyWithImpl(this._self, this._then);

  final _StatsResult _self;
  final $Res Function(_StatsResult) _then;

/// Create a copy of StatsResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? matchedCount = null,Object? seatedCount = null,Object? probability = freezed,}) {
  return _then(_StatsResult(
matchedCount: null == matchedCount ? _self.matchedCount : matchedCount // ignore: cast_nullable_to_non_nullable
as int,seatedCount: null == seatedCount ? _self.seatedCount : seatedCount // ignore: cast_nullable_to_non_nullable
as int,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
