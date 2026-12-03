import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/profile_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabase;

  AuthRepositoryImpl(this._supabase);

  @override
  Future<UserEntity?> getCurrentUser() async {
    final authUser = _supabase.auth.currentUser;
    if (authUser == null) return null;

    try {
      final row = await _supabase
          .from('profiles')
          .select()
          .eq('id', authUser.id)
          .maybeSingle();

      if (row == null) {
        return UserEntity(
          id: authUser.id,
          email: authUser.email ?? '',
          fullName:
          authUser.userMetadata?['full_name'] as String? ?? 'مستخدم جديد',
        );
      }

      return ProfileModel.fromJson(Map<String, dynamic>.from(row))
          .toEntity(authUser.email ?? '');
    } catch (e) {
      throw AuthFailure('تعذر جلب بيانات المستخدم: $e');
    }
  }

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final res = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      final authUser = res.user;
      if (authUser == null) {
        throw const AuthFailure('فشل تسجيل الدخول، تحقق من البيانات.');
      }

      final current = await getCurrentUser();
      return current ??
          UserEntity(
            id: authUser.id,
            email: authUser.email ?? email.trim(),
            fullName:
            authUser.userMetadata?['full_name'] as String? ?? 'مستخدم',
          );
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw AuthFailure('حدث خطأ أثناء تسجيل الدخول: $e');
    }
  }

  @override
  Future<UserEntity> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    try {
      final cleanName = fullName.trim();
      final cleanPhone = phone?.trim();

      final res = await _supabase.auth.signUp(
        email: email.trim(),
        password: password,
        data: {
          'full_name': cleanName,
          if (cleanPhone != null && cleanPhone.isNotEmpty) 'phone': cleanPhone,
        },
      );

      final authUser = res.user;
      if (authUser == null) {
        throw const AuthFailure('تعذر إنشاء الحساب.');
      }

      final profileData = <String, dynamic>{
        'id': authUser.id,
        'full_name': cleanName,
        if (cleanPhone != null && cleanPhone.isNotEmpty) 'phone': cleanPhone,
      };

      await _supabase.from('profiles').upsert(profileData);

      return UserEntity(
        id: authUser.id,
        email: authUser.email ?? email.trim(),
        fullName: cleanName,
        phone: (cleanPhone != null && cleanPhone.isNotEmpty) ? cleanPhone : null,
      );
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw AuthFailure('حدث خطأ أثناء إنشاء الحساب: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw AuthFailure('تعذر تسجيل الخروج: $e');
    }
  }
}