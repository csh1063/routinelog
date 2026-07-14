// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'folder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Folder {

 String get id; String get name; String get activityTypeId; DateTime get createdAt;/// "연구" 활동 유형처럼 폴더 생성 시 사용자가 직접 정의한 조건 스키마.
/// 지하철/카페 웨이팅처럼 코드에 고정된 스키마를 쓰는 활동 유형에서는 null이다.
/// [Folder]는 JSON 직렬화를 실제로 쓰지 않아(SQLite repository가 컬럼을 직접
/// 다룸) fromJson/toJson 생성에서는 제외한다.
@JsonKey(includeFromJson: false, includeToJson: false) List<ActivityFieldSchema>? get customFieldSchema;/// "연구" 활동 유형에서 사용자가 직접 지은 결과값 이름(예: "황금 추출").
@JsonKey(includeFromJson: false, includeToJson: false) String? get resultLabel;
/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FolderCopyWith<Folder> get copyWith => _$FolderCopyWithImpl<Folder>(this as Folder, _$identity);

  /// Serializes this Folder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Folder&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.activityTypeId, activityTypeId) || other.activityTypeId == activityTypeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.customFieldSchema, customFieldSchema)&&(identical(other.resultLabel, resultLabel) || other.resultLabel == resultLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,activityTypeId,createdAt,const DeepCollectionEquality().hash(customFieldSchema),resultLabel);

@override
String toString() {
  return 'Folder(id: $id, name: $name, activityTypeId: $activityTypeId, createdAt: $createdAt, customFieldSchema: $customFieldSchema, resultLabel: $resultLabel)';
}


}

/// @nodoc
abstract mixin class $FolderCopyWith<$Res>  {
  factory $FolderCopyWith(Folder value, $Res Function(Folder) _then) = _$FolderCopyWithImpl;
@useResult
$Res call({
 String id, String name, String activityTypeId, DateTime createdAt,@JsonKey(includeFromJson: false, includeToJson: false) List<ActivityFieldSchema>? customFieldSchema,@JsonKey(includeFromJson: false, includeToJson: false) String? resultLabel
});




}
/// @nodoc
class _$FolderCopyWithImpl<$Res>
    implements $FolderCopyWith<$Res> {
  _$FolderCopyWithImpl(this._self, this._then);

  final Folder _self;
  final $Res Function(Folder) _then;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? activityTypeId = null,Object? createdAt = null,Object? customFieldSchema = freezed,Object? resultLabel = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,activityTypeId: null == activityTypeId ? _self.activityTypeId : activityTypeId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customFieldSchema: freezed == customFieldSchema ? _self.customFieldSchema : customFieldSchema // ignore: cast_nullable_to_non_nullable
as List<ActivityFieldSchema>?,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Folder].
extension FolderPatterns on Folder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Folder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Folder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Folder value)  $default,){
final _that = this;
switch (_that) {
case _Folder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Folder value)?  $default,){
final _that = this;
switch (_that) {
case _Folder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String activityTypeId,  DateTime createdAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<ActivityFieldSchema>? customFieldSchema, @JsonKey(includeFromJson: false, includeToJson: false)  String? resultLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Folder() when $default != null:
return $default(_that.id,_that.name,_that.activityTypeId,_that.createdAt,_that.customFieldSchema,_that.resultLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String activityTypeId,  DateTime createdAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<ActivityFieldSchema>? customFieldSchema, @JsonKey(includeFromJson: false, includeToJson: false)  String? resultLabel)  $default,) {final _that = this;
switch (_that) {
case _Folder():
return $default(_that.id,_that.name,_that.activityTypeId,_that.createdAt,_that.customFieldSchema,_that.resultLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String activityTypeId,  DateTime createdAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<ActivityFieldSchema>? customFieldSchema, @JsonKey(includeFromJson: false, includeToJson: false)  String? resultLabel)?  $default,) {final _that = this;
switch (_that) {
case _Folder() when $default != null:
return $default(_that.id,_that.name,_that.activityTypeId,_that.createdAt,_that.customFieldSchema,_that.resultLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Folder implements Folder {
  const _Folder({required this.id, required this.name, required this.activityTypeId, required this.createdAt, @JsonKey(includeFromJson: false, includeToJson: false) final  List<ActivityFieldSchema>? customFieldSchema, @JsonKey(includeFromJson: false, includeToJson: false) this.resultLabel}): _customFieldSchema = customFieldSchema;
  factory _Folder.fromJson(Map<String, dynamic> json) => _$FolderFromJson(json);

@override final  String id;
@override final  String name;
@override final  String activityTypeId;
@override final  DateTime createdAt;
/// "연구" 활동 유형처럼 폴더 생성 시 사용자가 직접 정의한 조건 스키마.
/// 지하철/카페 웨이팅처럼 코드에 고정된 스키마를 쓰는 활동 유형에서는 null이다.
/// [Folder]는 JSON 직렬화를 실제로 쓰지 않아(SQLite repository가 컬럼을 직접
/// 다룸) fromJson/toJson 생성에서는 제외한다.
 final  List<ActivityFieldSchema>? _customFieldSchema;
/// "연구" 활동 유형처럼 폴더 생성 시 사용자가 직접 정의한 조건 스키마.
/// 지하철/카페 웨이팅처럼 코드에 고정된 스키마를 쓰는 활동 유형에서는 null이다.
/// [Folder]는 JSON 직렬화를 실제로 쓰지 않아(SQLite repository가 컬럼을 직접
/// 다룸) fromJson/toJson 생성에서는 제외한다.
@override@JsonKey(includeFromJson: false, includeToJson: false) List<ActivityFieldSchema>? get customFieldSchema {
  final value = _customFieldSchema;
  if (value == null) return null;
  if (_customFieldSchema is EqualUnmodifiableListView) return _customFieldSchema;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// "연구" 활동 유형에서 사용자가 직접 지은 결과값 이름(예: "황금 추출").
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? resultLabel;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FolderCopyWith<_Folder> get copyWith => __$FolderCopyWithImpl<_Folder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FolderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Folder&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.activityTypeId, activityTypeId) || other.activityTypeId == activityTypeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._customFieldSchema, _customFieldSchema)&&(identical(other.resultLabel, resultLabel) || other.resultLabel == resultLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,activityTypeId,createdAt,const DeepCollectionEquality().hash(_customFieldSchema),resultLabel);

@override
String toString() {
  return 'Folder(id: $id, name: $name, activityTypeId: $activityTypeId, createdAt: $createdAt, customFieldSchema: $customFieldSchema, resultLabel: $resultLabel)';
}


}

/// @nodoc
abstract mixin class _$FolderCopyWith<$Res> implements $FolderCopyWith<$Res> {
  factory _$FolderCopyWith(_Folder value, $Res Function(_Folder) _then) = __$FolderCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String activityTypeId, DateTime createdAt,@JsonKey(includeFromJson: false, includeToJson: false) List<ActivityFieldSchema>? customFieldSchema,@JsonKey(includeFromJson: false, includeToJson: false) String? resultLabel
});




}
/// @nodoc
class __$FolderCopyWithImpl<$Res>
    implements _$FolderCopyWith<$Res> {
  __$FolderCopyWithImpl(this._self, this._then);

  final _Folder _self;
  final $Res Function(_Folder) _then;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? activityTypeId = null,Object? createdAt = null,Object? customFieldSchema = freezed,Object? resultLabel = freezed,}) {
  return _then(_Folder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,activityTypeId: null == activityTypeId ? _self.activityTypeId : activityTypeId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,customFieldSchema: freezed == customFieldSchema ? _self._customFieldSchema : customFieldSchema // ignore: cast_nullable_to_non_nullable
as List<ActivityFieldSchema>?,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
