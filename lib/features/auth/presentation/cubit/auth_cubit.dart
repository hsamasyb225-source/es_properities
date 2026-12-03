import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failure.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(const AuthState.initial());

  Future<void> checkSession() async {
    emit(const AuthState.loading());
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        emit(AuthState.authenticated(user));
      } else {
        emit(const AuthState.unauthenticated());
      }
    } on Failure catch (e) {
      emit(AuthState.error(e.message));
    } catch (_) {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());
    try {
      final user = await _repository.signIn(email: email, password: password);
      emit(AuthState.authenticated(user));
    } on Failure catch (e) {
      emit(AuthState.error(e.message));
    } catch (e) {
      emit(AuthState.error('حدث خطأ غير متوقع: $e'));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    emit(const AuthState.loading());
    try {
      final user = await _repository.signUp(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
      );
      emit(AuthState.authenticated(user));
    } on Failure catch (e) {
      emit(AuthState.error(e.message));
    } catch (e) {
      emit(AuthState.error('حدث خطأ غير متوقع: $e'));
    }
  }

  Future<void> signOut() async {
    emit(const AuthState.loading());
    try {
      await _repository.signOut();
      emit(const AuthState.unauthenticated());
    } on Failure catch (e) {
      emit(AuthState.error(e.message));
    }
  }
}