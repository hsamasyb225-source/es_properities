// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PropertyModel _$PropertyModelFromJson(Map<String, dynamic> json) =>
    _PropertyModel(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      countryCode: json['country_code'] as String,
      city: json['city'] as String,
      district: json['district'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      propertyType: json['property_type'] as String,
      listingType: json['listing_type'] as String,
      price: (json['price'] as num).toDouble(),
      currencyCode: json['currency_code'] as String,
      imageUrl: json['image_url'] as String?,
      areaSqm: (json['area_sqm'] as num?)?.toDouble(),
      bedrooms: (json['bedrooms'] as num?)?.toInt(),
      bathrooms: (json['bathrooms'] as num?)?.toInt(),
      status: json['status'] as String? ?? 'active',
    );

Map<String, dynamic> _$PropertyModelToJson(_PropertyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'country_code': instance.countryCode,
      'city': instance.city,
      'district': instance.district,
      'title': instance.title,
      'description': instance.description,
      'property_type': instance.propertyType,
      'listing_type': instance.listingType,
      'price': instance.price,
      'currency_code': instance.currencyCode,
      'image_url': instance.imageUrl,
      'area_sqm': instance.areaSqm,
      'bedrooms': instance.bedrooms,
      'bathrooms': instance.bathrooms,
      'status': instance.status,
    };
