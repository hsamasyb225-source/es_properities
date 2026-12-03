import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/property_entity.dart';

part 'property_model.freezed.dart';
part 'property_model.g.dart';

@freezed
abstract class PropertyModel with _$PropertyModel {
  const PropertyModel._();

  const factory PropertyModel({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    @JsonKey(name: 'country_code') required String countryCode,
    required String city,
    String? district,
    required String title,
    required String description,
    @JsonKey(name: 'property_type') required String propertyType,
    @JsonKey(name: 'listing_type') required String listingType,
    required double price,
    @JsonKey(name: 'currency_code') required String currencyCode,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'area_sqm') double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    @Default('active') String status,
  }) = _PropertyModel;

  factory PropertyModel.fromJson(Map<String, dynamic> json) =>
      _$PropertyModelFromJson(json);

  factory PropertyModel.fromEntity(PropertyEntity entity) {
    return PropertyModel(
      id: entity.id,
      ownerId: entity.ownerId,
      countryCode: entity.countryCode,
      city: entity.city,
      district: entity.district,
      title: entity.title,
      description: entity.description,
      propertyType: entity.propertyType,
      listingType: entity.listingType,
      price: entity.price,
      currencyCode: entity.currencyCode,
      imageUrl: entity.imageUrl,
      areaSqm: entity.areaSqm,
      bedrooms: entity.bedrooms,
      bathrooms: entity.bathrooms,
      status: entity.status,
    );
  }

  PropertyEntity toEntity() {
    return PropertyEntity(
      id: id,
      ownerId: ownerId,
      countryCode: countryCode,
      city: city,
      district: district,
      title: title,
      description: description,
      propertyType: propertyType,
      listingType: listingType,
      price: price,
      currencyCode: currencyCode,
      imageUrl: imageUrl,
      areaSqm: areaSqm,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      status: status,
    );
  }

  /// يحضّر JSON للإدخال (INSERT) دون إرسال id أو حقول غير موجودة في جدول properties
  Map<String, dynamic> toInsertJson() {
    final json = toJson();
    json.remove('id');
    json.remove('image_url');
    return json;
  }
}