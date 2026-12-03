import 'package:equatable/equatable.dart';

class PropertyEntity extends Equatable {
  final String id;
  final String ownerId;
  final String countryCode;
  final String city;
  final String? district;
  final String title;
  final String description;
  final String propertyType;
  final String listingType;
  final double price;
  final String currencyCode;
  final String? imageUrl;
  final double? areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final String status;

  const PropertyEntity({
    required this.id,
    required this.ownerId,
    required this.countryCode,
    required this.city,
    this.district,
    required this.title,
    required this.description,
    required this.propertyType,
    required this.listingType,
    required this.price,
    required this.currencyCode,
    this.imageUrl,
    this.areaSqm,
    this.bedrooms,
    this.bathrooms,
    this.status = 'active',
  });

  @override
  List<Object?> get props => [
    id,
    ownerId,
    countryCode,
    city,
    district,
    title,
    description,
    propertyType,
    listingType,
    price,
    currencyCode,
    imageUrl,
    areaSqm,
    bedrooms,
    bathrooms,
    status,
  ];
}