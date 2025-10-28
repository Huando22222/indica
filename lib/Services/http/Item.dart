import 'package:json_annotation/json_annotation.dart';

part 'Item.g.dart';

//command build: flutter pub run build_runner build
@JsonSerializable()
class Item {
  late String date;
  late int temperatureC;
  late int temperatureF;
  late String summary;
  Item();
  // Item(
  //     {required this.date,
  //     required this.temperatureC,
  //     required this.temperatureF,
  //     required this.summary});

  /// Connect the generated [_$PersonFromJson] function to the `fromJson`
  /// factory.
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ItemToJson(this);
  //actory Item.fromJson(Map<String, dynamic> json) => _itemFromJson(json);
  // Map<String, dynamic> toJson() {
  //   return {
  //     'date': date,
  //     'temperatureC': temperatureC,
  //     'temperatureF': temperatureF,
  //     'summary': summary
  //   };
  //}
}

// Item _itemFromJson(Map<String, dynamic> json) {
//   return Item(
//     date: json['date'] as String,
//     temperatureC: json['temperatureC'] as int,
//     temperatureF: json['temperatureF'] as int,
//     summary: json['summary'] as String,
//   );
// }
