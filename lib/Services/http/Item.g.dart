// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item()
  ..date = json['date'] as String
  ..temperatureC = json['temperatureC'] as int
  ..temperatureF = json['temperatureF'] as int
  ..summary = json['summary'] as String;

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
      'date': instance.date,
      'temperatureC': instance.temperatureC,
      'temperatureF': instance.temperatureF,
      'summary': instance.summary,
    };
