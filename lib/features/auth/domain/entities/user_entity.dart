class UserEntity {
  final String id;
  final String email;
  final String fullName;
  final String? phone;
  final String? whatsapp;
  final String? avatarUrl;
  final bool isVerified;

  const UserEntity({
    required this.id,
    required this.email,
    required this.fullName,
    this.phone,
    this.whatsapp,
    this.avatarUrl,
    this.isVerified = false,
  });

  UserEntity copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phone,
    String? whatsapp,
    String? avatarUrl,
    bool? isVerified,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}