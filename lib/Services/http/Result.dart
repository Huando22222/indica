import 'package:json_annotation/json_annotation.dart';
part 'Result.g.dart';

@JsonSerializable()
class Result {
  Result();
  bool Succeeded = false;
  String? Message = '';
  List<String>? Errors = [];
  dynamic Data = [];

  factory Result.fromJson(Map<String, dynamic>? json) => _$ResultFromJson(
      json ?? {'succeeded': false, 'message': '', 'errors': [], 'data': null});

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
