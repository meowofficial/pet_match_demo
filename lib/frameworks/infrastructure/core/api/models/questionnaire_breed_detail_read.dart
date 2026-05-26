// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_breed_section_read.dart';

part 'questionnaire_breed_detail_read.g.dart';

@JsonSerializable()
class QuestionnaireBreedDetailRead {
  const QuestionnaireBreedDetailRead({
    required this.breedId,
    required this.breedCode,
    required this.breedName,
    this.petType,
    this.summary,
    this.imageUrl,
    this.galleryUrl,
    this.galleryImages,
    this.sections,
  });

  factory QuestionnaireBreedDetailRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireBreedDetailReadFromJson(json);

  /// Breed id.
  @JsonKey(name: 'breed_id')
  final int breedId;

  /// Breed code.
  @JsonKey(name: 'breed_code')
  final String breedCode;

  /// Breed name.
  @JsonKey(name: 'breed_name')
  final String breedName;
  @JsonKey(name: 'pet_type')
  final String? petType;
  final String? summary;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'gallery_url')
  final String? galleryUrl;
  @JsonKey(name: 'gallery_images')
  final List<String>? galleryImages;
  final List<QuestionnaireBreedSectionRead>? sections;

  Map<String, Object?> toJson() => _$QuestionnaireBreedDetailReadToJson(this);
}
