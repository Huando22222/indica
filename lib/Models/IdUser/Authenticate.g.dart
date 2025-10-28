// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Authenticate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Authenticate _$AuthenticateFromJson(Map<String, dynamic> json) => Authenticate()
  ..id = json['id'] as String?
  ..username = json['username'] as String?
  ..email = json['email'] as String?
  ..Phone = json['Phone'] as String?
  ..roles = (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..isverified = json['isverified'] as bool?
  ..jwtoken = json['jwtoken'] as String?
  ..refreshtoken = json['refreshtoken'] as String?;

Map<String, dynamic> _$AuthenticateToJson(Authenticate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'Phone': instance.Phone,
      'roles': instance.roles,
      'isverified': instance.isverified,
      'jwtoken': instance.jwtoken,
      'refreshtoken': instance.refreshtoken,
    };
