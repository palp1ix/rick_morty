import 'package:json_annotation/json_annotation.dart';

part 'info_model.g.dart';

@JsonSerializable()
class InfoModel {
  InfoModel({
    required this.count,
    required this.pages,
    this.next = '',
    this.prev = '',
  });

  final int count;
  final int pages;
  final String? next;
  final String? prev;


  /// Connect the generated [_$InfoModelFromJson] function to the `fromJson`
  /// factory.
  factory InfoModel.fromJson(Map<String, dynamic> json) => _$InfoModelFromJson(json);

  /// Connect the generated [_$InfoModelToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$InfoModelToJson(this);
}
