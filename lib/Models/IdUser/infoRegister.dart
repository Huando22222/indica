import 'package:json_annotation/json_annotation.dart';
part 'infoRegister.g.dart';

@JsonSerializable()
class infoRegister {
  infoRegister();
  late String userName;
  late String passWord;
  late String confirmPassWord;
  late String email;
  bool emailConfirmed = true;
  String? phoneNumber;

  factory infoRegister.fromJson(Map<String, dynamic> json) =>
      _$infoRegisterFromJson(json);

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$infoRegisterToJson(this);
}
