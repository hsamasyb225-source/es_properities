import 'package:equatable/equatable.dart';

class CountryEntity extends Equatable {
  final String code;
  final String nameEn;
  final String nameAr;
  final String defaultCurrency;
  final String? phoneCode;

  const CountryEntity({
    required this.code,
    required this.nameEn,
    required this.nameAr,
    required this.defaultCurrency,
    this.phoneCode,
  });

  String get displayLabel => nameAr.trim().isNotEmpty ? nameAr : nameEn;

  @override
  List<Object?> get props => [
    code,
    nameEn,
    nameAr,
    defaultCurrency,
    phoneCode,
  ];
}