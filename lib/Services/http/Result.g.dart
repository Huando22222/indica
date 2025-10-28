// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Result _$ResultFromJson(Map<String, dynamic> json) => Result()
  ..Succeeded = json['succeeded'] as bool
  ..Message = json['message'] as String?
  ..Errors =
      (json['errors'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..Data = json['data'];

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'Succeeded': instance.Succeeded,
      'Message': instance.Message,
      'Errors': instance.Errors,
      'Data': instance.Data,
    };
