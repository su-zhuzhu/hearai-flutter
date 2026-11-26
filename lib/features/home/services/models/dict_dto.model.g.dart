// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dict_dto.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DictDtoModel _$DictDtoModelFromJson(Map<String, dynamic> json) => DictDtoModel(
  word: json['word'] as String,
  translation: json['translation'] as String,
  ukPhonetic: json['ukPhonetic'] as String,
  usPhonetic: json['usPhonetic'] as String,
  ukPronUrl: json['ukPronUrl'] as String?,
  usPronUrl: json['usPronUrl'] as String?,
);

Map<String, dynamic> _$DictDtoModelToJson(DictDtoModel instance) =>
    <String, dynamic>{
      'word': instance.word,
      'translation': instance.translation,
      'ukPhonetic': instance.ukPhonetic,
      'usPhonetic': instance.usPhonetic,
      'ukPronUrl': instance.ukPronUrl,
      'usPronUrl': instance.usPronUrl,
    };
