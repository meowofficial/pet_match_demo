// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_breed_detail_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireBreedDetailRead _$QuestionnaireBreedDetailReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireBreedDetailRead(
  breedId: (json['breed_id'] as num).toInt(),
  breedCode: json['breed_code'] as String,
  breedName: json['breed_name'] as String,
  petType: json['pet_type'] as String?,
  summary: json['summary'] as String?,
  imageUrl: json['image_url'] as String?,
  galleryUrl: json['gallery_url'] as String?,
  galleryImages: (json['gallery_images'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  sections: (json['sections'] as List<dynamic>?)
      ?.map(
        (e) =>
            QuestionnaireBreedSectionRead.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$QuestionnaireBreedDetailReadToJson(
  QuestionnaireBreedDetailRead instance,
) => <String, dynamic>{
  'breed_id': instance.breedId,
  'breed_code': instance.breedCode,
  'breed_name': instance.breedName,
  'pet_type': instance.petType,
  'summary': instance.summary,
  'image_url': instance.imageUrl,
  'gallery_url': instance.galleryUrl,
  'gallery_images': instance.galleryImages,
  'sections': instance.sections?.map((e) => e.toJson()).toList(),
};
