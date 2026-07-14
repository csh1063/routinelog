// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActivityRecord _$ActivityRecordFromJson(Map<String, dynamic> json) =>
    _ActivityRecord(
      id: json['id'] as String,
      activityTypeId: json['activityTypeId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      fields: json['fields'] as Map<String, dynamic>,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$ActivityRecordToJson(_ActivityRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'activityTypeId': instance.activityTypeId,
      'timestamp': instance.timestamp.toIso8601String(),
      'fields': instance.fields,
      'note': instance.note,
    };
