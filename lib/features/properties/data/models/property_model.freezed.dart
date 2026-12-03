// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PropertyModel {

 String get id;@JsonKey(name: 'owner_id') String get ownerId;@JsonKey(name: 'country_code') String get countryCode; String get city; String? get district; String get title; String get description;@JsonKey(name: 'property_type') String get propertyType;@JsonKey(name: 'listing_type') String get listingType; double get price;@JsonKey(name: 'currency_code') String get currencyCode;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'area_sqm') double? get areaSqm; int? get bedrooms; int? get bathrooms; String get status;
/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyModelCopyWith<PropertyModel> get copyWith => _$PropertyModelCopyWithImpl<PropertyModel>(this as PropertyModel, _$identity);

  /// Serializes this PropertyModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PropertyModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.propertyType, _this.propertyType) || other.propertyType == _this.propertyType)&&(identical(other.listingType, _this.listingType) || other.listingType == _this.listingType)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.areaSqm, _this.areaSqm) || other.areaSqm == _this.areaSqm)&&(identical(other.bedrooms, _this.bedrooms) || other.bedrooms == _this.bedrooms)&&(identical(other.bathrooms, _this.bathrooms) || other.bathrooms == _this.bathrooms)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PropertyModel;
  return Object.hash(runtimeType,_this.id,_this.ownerId,_this.countryCode,_this.city,_this.district,_this.title,_this.description,_this.propertyType,_this.listingType,_this.price,_this.currencyCode,_this.imageUrl,_this.areaSqm,_this.bedrooms,_this.bathrooms,_this.status);
}

@override
String toString() {
  final _this = this as PropertyModel;
  return 'PropertyModel(id: ${_this.id}, ownerId: ${_this.ownerId}, countryCode: ${_this.countryCode}, city: ${_this.city}, district: ${_this.district}, title: ${_this.title}, description: ${_this.description}, propertyType: ${_this.propertyType}, listingType: ${_this.listingType}, price: ${_this.price}, currencyCode: ${_this.currencyCode}, imageUrl: ${_this.imageUrl}, areaSqm: ${_this.areaSqm}, bedrooms: ${_this.bedrooms}, bathrooms: ${_this.bathrooms}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $PropertyModelCopyWith<$Res>  {
  factory $PropertyModelCopyWith(PropertyModel value, $Res Function(PropertyModel) _then) = _$PropertyModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'country_code') String countryCode, String city, String? district, String title, String description,@JsonKey(name: 'property_type') String propertyType,@JsonKey(name: 'listing_type') String listingType, double price,@JsonKey(name: 'currency_code') String currencyCode,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'area_sqm') double? areaSqm, int? bedrooms, int? bathrooms, String status
});




}
/// @nodoc
class _$PropertyModelCopyWithImpl<$Res>
    implements $PropertyModelCopyWith<$Res> {
  _$PropertyModelCopyWithImpl(this._self, this._then);

  final PropertyModel _self;
  final $Res Function(PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? countryCode = null,Object? city = null,Object? district = freezed,Object? title = null,Object? description = null,Object? propertyType = null,Object? listingType = null,Object? price = null,Object? currencyCode = null,Object? imageUrl = freezed,Object? areaSqm = freezed,Object? bedrooms = freezed,Object? bathrooms = freezed,Object? status = null,}) {
  return _then(PropertyModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String,listingType: null == listingType ? _self.listingType : listingType // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyModel].
extension PropertyModelPatterns on PropertyModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyModel value)  $default,){
final _that = this;
switch (_that) {
case _PropertyModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyModel value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'country_code')  String countryCode,  String city,  String? district,  String title,  String description, @JsonKey(name: 'property_type')  String propertyType, @JsonKey(name: 'listing_type')  String listingType,  double price, @JsonKey(name: 'currency_code')  String currencyCode, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'area_sqm')  double? areaSqm,  int? bedrooms,  int? bathrooms,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.countryCode,_that.city,_that.district,_that.title,_that.description,_that.propertyType,_that.listingType,_that.price,_that.currencyCode,_that.imageUrl,_that.areaSqm,_that.bedrooms,_that.bathrooms,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'country_code')  String countryCode,  String city,  String? district,  String title,  String description, @JsonKey(name: 'property_type')  String propertyType, @JsonKey(name: 'listing_type')  String listingType,  double price, @JsonKey(name: 'currency_code')  String currencyCode, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'area_sqm')  double? areaSqm,  int? bedrooms,  int? bathrooms,  String status)  $default,) {final _that = this;
switch (_that) {
case _PropertyModel():
return $default(_that.id,_that.ownerId,_that.countryCode,_that.city,_that.district,_that.title,_that.description,_that.propertyType,_that.listingType,_that.price,_that.currencyCode,_that.imageUrl,_that.areaSqm,_that.bedrooms,_that.bathrooms,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'country_code')  String countryCode,  String city,  String? district,  String title,  String description, @JsonKey(name: 'property_type')  String propertyType, @JsonKey(name: 'listing_type')  String listingType,  double price, @JsonKey(name: 'currency_code')  String currencyCode, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'area_sqm')  double? areaSqm,  int? bedrooms,  int? bathrooms,  String status)?  $default,) {final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.countryCode,_that.city,_that.district,_that.title,_that.description,_that.propertyType,_that.listingType,_that.price,_that.currencyCode,_that.imageUrl,_that.areaSqm,_that.bedrooms,_that.bathrooms,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyModel extends PropertyModel {
  const _PropertyModel({required this.id, @JsonKey(name: 'owner_id') required this.ownerId, @JsonKey(name: 'country_code') required this.countryCode, required this.city, this.district, required this.title, required this.description, @JsonKey(name: 'property_type') required this.propertyType, @JsonKey(name: 'listing_type') required this.listingType, required this.price, @JsonKey(name: 'currency_code') required this.currencyCode, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'area_sqm') this.areaSqm, this.bedrooms, this.bathrooms, this.status = 'active'}): super._();
  factory _PropertyModel.fromJson(Map<String, dynamic> json) => _$PropertyModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'owner_id') final  String ownerId;
@override@JsonKey(name: 'country_code') final  String countryCode;
@override final  String city;
@override final  String? district;
@override final  String title;
@override final  String description;
@override@JsonKey(name: 'property_type') final  String propertyType;
@override@JsonKey(name: 'listing_type') final  String listingType;
@override final  double price;
@override@JsonKey(name: 'currency_code') final  String currencyCode;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'area_sqm') final  double? areaSqm;
@override final  int? bedrooms;
@override final  int? bathrooms;
@override@JsonKey() final  String status;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyModelCopyWith<_PropertyModel> get copyWith => __$PropertyModelCopyWithImpl<_PropertyModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyModel&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.listingType, listingType) || other.listingType == listingType)&&(identical(other.price, price) || other.price == price)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.areaSqm, areaSqm) || other.areaSqm == areaSqm)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,ownerId,countryCode,city,district,title,description,propertyType,listingType,price,currencyCode,imageUrl,areaSqm,bedrooms,bathrooms,status);
}

@override
String toString() {
    return 'PropertyModel(id: $id, ownerId: $ownerId, countryCode: $countryCode, city: $city, district: $district, title: $title, description: $description, propertyType: $propertyType, listingType: $listingType, price: $price, currencyCode: $currencyCode, imageUrl: $imageUrl, areaSqm: $areaSqm, bedrooms: $bedrooms, bathrooms: $bathrooms, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PropertyModelCopyWith<$Res> implements $PropertyModelCopyWith<$Res> {
  factory _$PropertyModelCopyWith(_PropertyModel value, $Res Function(_PropertyModel) _then) = __$PropertyModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'country_code') String countryCode, String city, String? district, String title, String description,@JsonKey(name: 'property_type') String propertyType,@JsonKey(name: 'listing_type') String listingType, double price,@JsonKey(name: 'currency_code') String currencyCode,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'area_sqm') double? areaSqm, int? bedrooms, int? bathrooms, String status
});




}
/// @nodoc
class __$PropertyModelCopyWithImpl<$Res>
    implements _$PropertyModelCopyWith<$Res> {
  __$PropertyModelCopyWithImpl(this._self, this._then);

  final _PropertyModel _self;
  final $Res Function(_PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? countryCode = null,Object? city = null,Object? district = freezed,Object? title = null,Object? description = null,Object? propertyType = null,Object? listingType = null,Object? price = null,Object? currencyCode = null,Object? imageUrl = freezed,Object? areaSqm = freezed,Object? bedrooms = freezed,Object? bathrooms = freezed,Object? status = null,}) {
  return _then(_PropertyModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String,listingType: null == listingType ? _self.listingType : listingType // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
