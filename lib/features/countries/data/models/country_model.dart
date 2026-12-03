import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/country_entity.dart';

part 'country_model.freezed.dart';
part 'country_model.g.dart';

@freezed
abstract class CountryModel with _$CountryModel {
  const CountryModel._();

  const factory CountryModel({
    required String code,
    @JsonKey(name: 'name_en') required String nameEn,
    @JsonKey(name: 'name_ar') required String nameAr,
    @JsonKey(name: 'default_currency') required String defaultCurrency,
    @JsonKey(name: 'phone_code') String? phoneCode,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);

  factory CountryModel.fromEntity(CountryEntity entity) {
    return CountryModel(
      code: entity.code.trim().toUpperCase(),
      nameEn: entity.nameEn,
      nameAr: entity.nameAr,
      defaultCurrency: entity.defaultCurrency.trim().toUpperCase(),
      phoneCode: entity.phoneCode,
    );
  }

  CountryEntity toEntity() {
    return CountryEntity(
      code: code.trim().toUpperCase(),
      nameEn: nameEn,
      nameAr: nameAr,
      defaultCurrency: defaultCurrency.trim().toUpperCase(),
      phoneCode: phoneCode,
    );
  }
}