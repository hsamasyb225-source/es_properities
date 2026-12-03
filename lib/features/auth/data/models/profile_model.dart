import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    required String id,
    @JsonKey(name: 'full_name') required String fullName,
    String? phone,
    String? whatsapp,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  UserEntity toEntity(String email) {
    return UserEntity(
      id: id,
      email: email,
      fullName: fullName,
      phone: phone,
      whatsapp: whatsapp,
      avatarUrl: avatarUrl,
      isVerified: isVerified,
    );
  }
}