import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/app_theme.dart';
import '../../../countries/domain/entities/country_entity.dart';
import '../../../countries/presentation/cubit/countries_cubit.dart';
import '../../../countries/presentation/cubit/countries_state.dart';
import '../../../properties/presentation/screens/home_screen.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  final Widget? onAuthenticatedRedirect;

  const LoginScreen({
    super.key,
    this.onAuthenticatedRedirect,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isSignUp = true;
  bool _obscurePassword = true;
  String? _selectedPhoneCode;

  @override
  void initState() {
    super.initState();
    context.read<CountriesCubit>().fetchCountries();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onModeChanged(bool newIsSignUp) {
    setState(() => _isSignUp = newIsSignUp);
    _formKey.currentState?.reset();
  }

  String _composeFullPhone() {
    final rawPhone = _phoneController.text.trim();
    if (rawPhone.isEmpty) return '';
    if (rawPhone.startsWith('+')) return rawPhone;
    final code = (_selectedPhoneCode ?? '').trim();
    if (code.isEmpty) return rawPhone;
    final normalizedCode = code.startsWith('+') ? code : '+$code';
    return '$normalizedCode $rawPhone';
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<AuthCubit>();
    if (_isSignUp) {
      cubit.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        fullName: _nameController.text.trim(),
        phone: _composeFullPhone(),
      );
    } else {
      cubit.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              state.whenOrNull(
                error: (message) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                },
                authenticated: (user) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('أهلاً بك، ${user.fullName}')),
                  );
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (route) => false,
                  );
                },              );
            },
            builder: (context, state) {
              final isLoading = state.maybeWhen(
                loading: () => true,
                orElse: () => false,
              );

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
                child: Column(
                  children: [
                    SizedBox(height: 12.h),

                    Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Icon(
                        Icons.apartment_rounded,
                        color: Colors.white,
                        size: 32.sp,
                      ),
                    ),
                    SizedBox(height: 14.h),

                    Text(
                      'ES Properties',
                      style: textTheme.headlineMedium,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      'سجّل دخولك أو أنشئ حساباً لإدارة عقاراتك',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),

                    Container(
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _AuthModeToggle(
                              isSignUp: _isSignUp,
                              onChanged: isLoading ? null : _onModeChanged,
                            ),
                            SizedBox(height: 20.h),

                            if (_isSignUp) ...[
                              _FieldLabel('الاسم الكامل'),
                              TextFormField(
                                controller: _nameController,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  hintText: 'أدخل اسمك الكامل',
                                ),
                                validator: (value) {
                                  if (!_isSignUp) return null;
                                  if (value == null || value.trim().isEmpty) {
                                    return 'الرجاء إدخال الاسم الكامل';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 14.h),
                            ],

                            _FieldLabel('البريد الإلكتروني'),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textDirection: TextDirection.ltr,
                              textAlign: TextAlign.right,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                hintText: 'name@example.com',
                                prefixIcon: Icon(Icons.mail_outline_rounded),
                              ),
                              validator: (value) {
                                final v = value?.trim() ?? '';
                                if (v.isEmpty || !v.contains('@') || !v.contains('.')) {
                                  return 'أدخل بريداً إلكترونياً صحيحاً';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 14.h),

                            if (_isSignUp) ...[
                              _FieldLabel('رقم الهاتف'),
                              _PhoneWithCountryCodeField(
                                controller: _phoneController,
                                selectedPhoneCode: _selectedPhoneCode,
                                onPhoneCodeChanged: (code) {
                                  setState(() => _selectedPhoneCode = code);
                                },
                              ),
                              SizedBox(height: 14.h),
                            ],

                            _FieldLabel('كلمة المرور'),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textDirection: TextDirection.ltr,
                              textAlign: TextAlign.right,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) {
                                if (!isLoading) _submit();
                              },
                              decoration: InputDecoration(
                                hintText: '••••••••',
                                prefixIcon: const Icon(Icons.lock_outline_rounded),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                  onPressed: () => setState(
                                        () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 22.h),

                            ElevatedButton(
                              onPressed: isLoading ? null : _submit,
                              child: isLoading
                                  ? SizedBox(
                                height: 22.h,
                                width: 22.h,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                                  : Text(
                                _isSignUp ? 'إنشاء الحساب' : 'تسجيل الدخول',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PhoneWithCountryCodeField extends StatelessWidget {
  final TextEditingController controller;
  final String? selectedPhoneCode;
  final ValueChanged<String?> onPhoneCodeChanged;

  const _PhoneWithCountryCodeField({
    required this.controller,
    required this.selectedPhoneCode,
    required this.onPhoneCodeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountriesCubit, CountriesState>(
      builder: (context, state) {
        final countriesWithCode = state.maybeWhen(
          loaded: (list) => list
              .where((c) => c.phoneCode != null && c.phoneCode!.trim().isNotEmpty)
              .toList(),
          orElse: () => const <CountryEntity>[],
        );

        final activeCode = selectedPhoneCode ??
            (countriesWithCode.isNotEmpty
                ? countriesWithCode.first.phoneCode
                : null);

        return Row(
          children: [
            if (countriesWithCode.isNotEmpty) ...[
              SizedBox(
                width: 108.w,
                child: DropdownButtonFormField<String>(
                  value: activeCode,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                  ),
                  items: countriesWithCode.map((c) {
                    final raw = c.phoneCode!.trim();
                    final label = raw.startsWith('+') ? raw : '+$raw';
                    return DropdownMenuItem<String>(
                      value: c.phoneCode,
                      child: Text(
                        '$label (${c.code})',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    );
                  }).toList(),
                  onChanged: onPhoneCodeChanged,
                ),
              ),
              SizedBox(width: 8.w),
            ],
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.phone,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.right,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: countriesWithCode.isEmpty
                      ? '+971 50 123 4567'
                      : '50 123 4567',
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _AuthModeToggle extends StatelessWidget {
  final bool isSignUp;
  final ValueChanged<bool>? onChanged;

  const _AuthModeToggle({
    required this.isSignUp,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleItem(
              label: 'إنشاء حساب',
              selected: isSignUp,
              onTap: onChanged == null ? null : () => onChanged!(true),
            ),
          ),
          Expanded(
            child: _ToggleItem(
              label: 'تسجيل الدخول',
              selected: !isSignUp,
              onTap: onChanged == null ? null : () => onChanged!(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const _ToggleItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}