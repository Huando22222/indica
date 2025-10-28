// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'infoRegister.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

infoRegister _$infoRegisterFromJson(Map<String, dynamic> json) => infoRegister()
  ..userName = json['userName'] as String
  ..passWord = json['passWord'] as String
  ..confirmPassWord = json['confirmPassWord'] as String
  ..email = json['email'] as String
  ..emailConfirmed = json['emailConfirmed'] as bool
  ..phoneNumber = json['phoneNumber'] as String?;

Map<String, dynamic> _$infoRegisterToJson(infoRegister instance) =>
    <String, dynamic>{
      'userName': instance.userName,
      'passWord': instance.passWord,
      'confirmPassWord': instance.confirmPassWord,
      'email': instance.email,
      'emailConfirmed': instance.emailConfirmed,
      'phoneNumber': instance.phoneNumber,
    };
