import 'package:json_annotation/json_annotation.dart';
part 'Authenticate.g.dart';

@JsonSerializable()
class Authenticate {
  Authenticate();
  late String? id;
  late String? username;
  late String? email;
  late String? Phone;
  late List<String>? roles;
  late bool? isverified;
  late String? jwtoken;
  late String? refreshtoken;

  /// Connect the generated [_$PersonFromJson] function to the `fromJson`
  /// factory.
  factory Authenticate.fromJson(Map<String, dynamic> json) =>
      _$AuthenticateFromJson(json);

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$AuthenticateToJson(this);
}
