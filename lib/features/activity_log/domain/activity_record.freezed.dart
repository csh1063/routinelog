// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityRecord {

 String get id; String get activityTypeId; DateTime get timestamp; Map<String, dynamic> get fields;/// 이 기록에 대한 자유 메모("고찰") — 모든 활동 유형에 공통으로 붙는
/// 선택적 필드라 [ActivityFieldSchema]가 아니라 여기 직접 둔다.
 String? get note;
/// Create a copy of ActivityRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityRecordCopyWith<ActivityRecord> get copyWith => _$ActivityRecordCopyWithImpl<ActivityRecord>(this as ActivityRecord, _$identity);

  /// Serializes this ActivityRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.activityTypeId, activityTypeId) || other.activityTypeId == activityTypeId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.fields, fields)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,activityTypeId,timestamp,const DeepCollectionEquality().hash(fields),note);

@override
String toString() {
  return 'ActivityRecord(id: $id, activityTypeId: $activityTypeId, timestamp: $timestamp, fields: $fields, note: $note)';
}


}

/// @nodoc
abstract mixin class $ActivityRecordCopyWith<$Res>  {
  factory $ActivityRecordCopyWith(ActivityRecord value, $Res Function(ActivityRecord) _then) = _$ActivityRecordCopyWithImpl;
@useResult
$Res call({
 String id, String activityTypeId, DateTime timestamp, Map<String, dynamic> fields, String? note
});




}
/// @nodoc
class _$ActivityRecordCopyWithImpl<$Res>
    implements $ActivityRecordCopyWith<$Res> {
  _$ActivityRecordCopyWithImpl(this._self, this._then);

  final ActivityRecord _self;
  final $Res Function(ActivityRecord) _then;

/// Create a copy of ActivityRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? activityTypeId = null,Object? timestamp = null,Object? fields = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,activityTypeId: null == activityTypeId ? _self.activityTypeId : activityTypeId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityRecord].
extension ActivityRecordPatterns on ActivityRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityRecord value)  $default,){
final _that = this;
switch (_that) {
case _ActivityRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String activityTypeId,  DateTime timestamp,  Map<String, dynamic> fields,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityRecord() when $default != null:
return $default(_that.id,_that.activityTypeId,_that.timestamp,_that.fields,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String activityTypeId,  DateTime timestamp,  Map<String, dynamic> fields,  String? note)  $default,) {final _that = this;
switch (_that) {
case _ActivityRecord():
return $default(_that.id,_that.activityTypeId,_that.timestamp,_that.fields,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String activityTypeId,  DateTime timestamp,  Map<String, dynamic> fields,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _ActivityRecord() when $default != null:
return $default(_that.id,_that.activityTypeId,_that.timestamp,_that.fields,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityRecord implements ActivityRecord {
  const _ActivityRecord({required this.id, required this.activityTypeId, required this.timestamp, required final  Map<String, dynamic> fields, this.note}): _fields = fields;
  factory _ActivityRecord.fromJson(Map<String, dynamic> json) => _$ActivityRecordFromJson(json);

@override final  String id;
@override final  String activityTypeId;
@override final  DateTime timestamp;
 final  Map<String, dynamic> _fields;
@override Map<String, dynamic> get fields {
  if (_fields is EqualUnmodifiableMapView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fields);
}

/// 이 기록에 대한 자유 메모("고찰") — 모든 활동 유형에 공통으로 붙는
/// 선택적 필드라 [ActivityFieldSchema]가 아니라 여기 직접 둔다.
@override final  String? note;

/// Create a copy of ActivityRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityRecordCopyWith<_ActivityRecord> get copyWith => __$ActivityRecordCopyWithImpl<_ActivityRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.activityTypeId, activityTypeId) || other.activityTypeId == activityTypeId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other._fields, _fields)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,activityTypeId,timestamp,const DeepCollectionEquality().hash(_fields),note);

@override
String toString() {
  return 'ActivityRecord(id: $id, activityTypeId: $activityTypeId, timestamp: $timestamp, fields: $fields, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ActivityRecordCopyWith<$Res> implements $ActivityRecordCopyWith<$Res> {
  factory _$ActivityRecordCopyWith(_ActivityRecord value, $Res Function(_ActivityRecord) _then) = __$ActivityRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String activityTypeId, DateTime timestamp, Map<String, dynamic> fields, String? note
});




}
/// @nodoc
class __$ActivityRecordCopyWithImpl<$Res>
    implements _$ActivityRecordCopyWith<$Res> {
  __$ActivityRecordCopyWithImpl(this._self, this._then);

  final _ActivityRecord _self;
  final $Res Function(_ActivityRecord) _then;

/// Create a copy of ActivityRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? activityTypeId = null,Object? timestamp = null,Object? fields = null,Object? note = freezed,}) {
  return _then(_ActivityRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,activityTypeId: null == activityTypeId ? _self.activityTypeId : activityTypeId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
