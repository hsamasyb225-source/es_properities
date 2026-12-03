// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountryModel _$CountryModelFromJson(Map<String, dynamic> json) =>
    _CountryModel(
      code: json['code'] as String,
      nameEn: json['name_en'] as String,
      nameAr: json['name_ar'] as String,
      defaultCurrency: json['default_currency'] as String,
      phoneCode: json['phone_code'] as String?,
    );

Map<String, dynamic> _$CountryModelToJson(_CountryModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'default_currency': instance.defaultCurrency,
      'phone_code': instance.phoneCode,
    };
