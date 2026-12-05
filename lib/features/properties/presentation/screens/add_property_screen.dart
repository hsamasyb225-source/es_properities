import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/app_theme.dart';
import '../../../countries/domain/entities/country_entity.dart';
import '../../../countries/presentation/cubit/countries_cubit.dart';
import '../../../countries/presentation/cubit/countries_state.dart';
import '../../domain/entities/property_entity.dart';
import '../cubit/properties_cubit.dart';
import '../cubit/properties_state.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  static const int _maxImages = 10;

  final _formKey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();

  final _propertyTypeController = TextEditingController();
  final _cityController = TextEditingController();
  final _districtController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _areaController = TextEditingController();
  final _bedroomsController = TextEditingController();
  final _bathroomsController = TextEditingController();

  final List<XFile> _selectedImages = [];

  String _listingType = 'sale'; // 'sale' | 'rent'
  String? _selectedCountryCode;
  String _currencyCode = 'USD';
  double? _latitude = 25.0805;
  double? _longitude = 55.1403;
  bool _isUploadingAndSaving = false;

  @override
  void initState() {
    super.initState();
    context.read<CountriesCubit>().fetchCountries(forceRefresh: true);
  }

  @override
  void dispose() {
    _propertyTypeController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    _bedroomsController.dispose();
    _bathroomsController.dispose();
    super.dispose();
  }

  void _onCountrySelected(CountryEntity? country) {
    if (country == null) return;
    setState(() {
      _selectedCountryCode = country.code;
      if (country.defaultCurrency.trim().isNotEmpty) {
        _currencyCode = country.defaultCurrency.trim().toUpperCase();
      }
    });
  }

  Future<void> _pickImages() async {
    final remaining = _maxImages - _selectedImages.length;
    if (remaining <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الحد الأقصى هو 10 صور لكل عقار')),
      );
      return;
    }

    try {
      final picked = await _imagePicker.pickMultiImage(imageQuality: 85);
      if (picked.isEmpty) return;

      const allowedExt = {'png', 'jpg', 'jpeg'};
      final validFiles = <XFile>[];
      bool hasInvalidExt = false;

      for (final file in picked) {
        final ext = file.path.split('.').last.toLowerCase();
        if (allowedExt.contains(ext)) {
          validFiles.add(file);
        } else {
          hasInvalidExt = true;
        }
      }

      if (hasInvalidExt && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يُسمح فقط بصيغ PNG أو JPG')),
        );
      }

      if (validFiles.isEmpty) return;

      setState(() {
        _selectedImages.addAll(validFiles.take(remaining));
      });

      if (validFiles.length > remaining && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تمت إضافة أول 10 صور فقط كحد أقصى')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تعذر اختيار الصور: $e')),
        );
      }
    }
  }

  void _removeImageAt(int index) {
    setState(() => _selectedImages.removeAt(index));
  }

  void _pickLocationDialog() {
    final latCtrl = TextEditingController(
      text: (_latitude ?? 25.0805).toStringAsFixed(4),
    );
    final lngCtrl = TextEditingController(
      text: (_longitude ?? 55.1403).toStringAsFixed(4),
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text(
            'إحداثيات الموقع',
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: latCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(labelText: 'خط العرض (Latitude)'),
              ),
              SizedBox(height: 10.h),
              TextFormField(
                controller: lngCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(labelText: 'خط الطول (Longitude)'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final lat = double.tryParse(latCtrl.text.trim());
                final lng = double.tryParse(lngCtrl.text.trim());
                setState(() {
                  if (lat != null) _latitude = lat;
                  if (lng != null) _longitude = lng;
                });
                Navigator.pop(ctx);
              },
              child: const Text('تأكيد'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _uploadPropertyImages({
    required String propertyId,
    required String userId,
  }) async {
    if (_selectedImages.isEmpty) return;

    final client = Supabase.instance.client;
    final storage = client.storage.from('property-images');

    for (int i = 0; i < _selectedImages.length; i++) {
      final file = _selectedImages[i];
      final rawExt = file.path.split('.').last.toLowerCase();
      final ext = (rawExt == 'png' || rawExt == 'jpg' || rawExt == 'jpeg')
          ? rawExt
          : 'jpg';
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_$i.$ext';
      final storagePath = '$userId/$propertyId/$fileName';

      await storage.upload(
        storagePath,
        File(file.path),
        fileOptions: FileOptions(
          contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
          upsert: false,
        ),
      );

      await client.from('property_images').insert({
        'property_id': propertyId,
        'storage_path': storagePath,
        'sort_order': i,
      });
    }
  }

  Future<void> _submitProperty() async {
    if (_isUploadingAndSaving) return;
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCountryCode == null || _selectedCountryCode!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى اختيار الدولة')),
      );
      return;
    }

    final price = double.tryParse(
      _priceController.text.trim().replaceAll(',', ''),
    );
    if (price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال سعر صحيح')),
      );
      return;
    }

    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null || userId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب تسجيل الدخول أولاً لنشر العقار')),
      );
      return;
    }

    final area = double.tryParse(
      _areaController.text.trim().replaceAll(',', ''),
    );
    final bedrooms = int.tryParse(_bedroomsController.text.trim());
    final bathrooms = int.tryParse(_bathroomsController.text.trim());

    setState(() => _isUploadingAndSaving = true);

    try {
      final client = Supabase.instance.client;
      final city = _cityController.text.trim();
      final district = _districtController.text.trim().isEmpty
          ? null
          : _districtController.text.trim();

      final payload = <String, dynamic>{
        'owner_id': userId,
        'country_code': _selectedCountryCode!,
        'city': city,
        'district': district,
        'address_line': district != null ? '$district - $city' : city,
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'property_type': _propertyTypeController.text.trim(),
        'listing_type': _listingType,
        'price': price,
        'currency_code': _currencyCode,
        'area_sqm': area,
        'bedrooms': bedrooms,
        'bathrooms': bathrooms,
        'status': 'active',
        if (_latitude != null && _longitude != null)
          'location': 'SRID=4326;POINT($_longitude $_latitude)',
      };

      final inserted = await client
          .from('properties')
          .insert(payload)
          .select('id')
          .single();

      final propertyId = inserted['id'].toString();

      await _uploadPropertyImages(
        propertyId: propertyId,
        userId: userId,
      );

      if (!mounted) return;
      context.read<PropertiesCubit>().fetchProperties();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم نشر العقار ورفع الصور بنجاح')),
      );
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تعذر نشر العقار: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isUploadingAndSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.textPrimary,
              size: 22.sp,
            ),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(
            'إضافة عقار جديد',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: AppColors.border),
          ),
        ),
        body: BlocListener<PropertiesCubit, PropertiesState>(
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
            );
          },
          child: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              children: [
                // 1. تبديل للبيع / للإيجار
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _ListingSegmentButton(
                          label: 'للبيع',
                          selected: _listingType == 'sale',
                          onTap: () => setState(() => _listingType = 'sale'),
                        ),
                      ),
                      Expanded(
                        child: _ListingSegmentButton(
                          label: 'للإيجار',
                          selected: _listingType == 'rent',
                          onTap: () => setState(() => _listingType = 'rent'),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // 2. نوع العقار (كتابة يدوية)
                _FieldLabel('نوع العقار'),
                TextFormField(
                  controller: _propertyTypeController,
                  textInputAction: TextInputAction.next,
                  decoration: _boxDecoration(
                    hint: 'مثال: أرض، فيلا، قصر، مزرعة، شقة، بناية، محل',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'يرجى إدخال نوع العقار'
                      : null,
                ),
                SizedBox(height: 16.h),

                // 3. صور العقار (حتى 10 صور)
                _FieldLabel('صور العقار'),
                InkWell(
                  onTap: _isUploadingAndSaving ? null : _pickImages,
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: 20.h,
                      horizontal: 16.w,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAFAFF),
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: const Color(0xFF6366F1),
                        width: 1.3,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 46.w,
                          height: 46.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCCFBF1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(
                            Icons.add_photo_alternate_outlined,
                            color: AppColors.primary,
                            size: 24.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          _selectedImages.isEmpty
                              ? 'اضغط لإضافة صور العقار'
                              : 'إضافة المزيد (${_selectedImages.length}/$_maxImages)',
                          style: TextStyle(
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'PNG أو JPG حتى 10 صور',
                          style: TextStyle(
                            fontSize: 11.5.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_selectedImages.isNotEmpty) ...[
                  SizedBox(height: 10.h),
                  SizedBox(
                    height: 86.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _selectedImages.length,
                      separatorBuilder: (_, _) => SizedBox(width: 8.w),
                      itemBuilder: (context, index) {
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: Image.file(
                                File(_selectedImages[index].path),
                                width: 86.w,
                                height: 86.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 4.h,
                              left: 4.w,
                              child: InkWell(
                                onTap: () => _removeImageAt(index),
                                child: Container(
                                  padding: EdgeInsets.all(2.w),
                                  decoration: const BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
                SizedBox(height: 16.h),

                // 4. الدولة + المدينة
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('الدولة'),
                          BlocConsumer<CountriesCubit, CountriesState>(
                            listener: (context, countryState) {
                              countryState.whenOrNull(
                                loaded: (countries) {
                                  if (countries.isEmpty) return;
                                  final currentValid = _selectedCountryCode != null &&
                                      countries.any(
                                            (c) => c.code.toUpperCase() == _selectedCountryCode!.toUpperCase(),
                                      );
                                  if (!currentValid) {
                                    final first = countries.first;
                                    final currency =
                                        context.read<CountriesCubit>().defaultCurrencyForCode(first.code) ??
                                            first.defaultCurrency;
                                    setState(() {
                                      _selectedCountryCode = first.code;
                                      if (currency.trim().isNotEmpty) {
                                        _currencyCode = currency.trim().toUpperCase();
                                      }
                                    });
                                  }
                                },
                              );
                            },
                            builder: (context, countryState) {
                              final countries = countryState.maybeWhen(
                                loaded: (list) => list,
                                orElse: () => const <CountryEntity>[],
                              );

                              final selectedValue = countries.any(
                                    (c) => c.code.toUpperCase() == (_selectedCountryCode ?? '').toUpperCase(),
                              )
                                  ? countries
                                  .firstWhere(
                                    (c) =>
                                c.code.toUpperCase() == (_selectedCountryCode ?? '').toUpperCase(),
                              )
                                  .code
                                  : null;

                              return DropdownButtonFormField<String>(
                                value: selectedValue,
                                isExpanded: true,
                                decoration: _boxDecoration(),
                                hint: Text(
                                  countryState.maybeWhen(
                                    loading: () => 'جاري التحميل...',
                                    error: (_) => 'تعذر جلب الدول',
                                    orElse: () => 'اختر الدولة',
                                  ),
                                  style: TextStyle(fontSize: 12.5.sp),
                                ),
                                items: countries
                                    .map(
                                      (c) => DropdownMenuItem<String>(
                                    value: c.code,
                                    child: Text(
                                      '${c.displayLabel} (${c.code})',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontSize: 12.5.sp),
                                    ),
                                  ),
                                )
                                    .toList(),
                                onChanged: (code) {
                                  if (code == null) return;
                                  final cubit = context.read<CountriesCubit>();
                                  final country = cubit.findByCode(code);
                                  final currency = cubit.defaultCurrencyForCode(code) ??
                                      country?.defaultCurrency ??
                                      _currencyCode;

                                  setState(() {
                                    _selectedCountryCode = country?.code ?? code;
                                    if (currency.trim().isNotEmpty) {
                                      _currencyCode = currency.trim().toUpperCase();
                                    }
                                  });
                                },
                                validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('المدينة'),
                          TextFormField(
                            controller: _cityController,
                            decoration: _boxDecoration(hint: 'مثال: دبي'),
                            validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // 5. الحي
                _FieldLabel('الحي'),
                TextFormField(
                  controller: _districtController,
                  decoration: _boxDecoration(hint: 'مثال: المارينا'),
                ),
                SizedBox(height: 16.h),

                // 6. العنوان
                _FieldLabel('العنوان'),
                TextFormField(
                  controller: _titleController,
                  decoration: _boxDecoration(
                    hint: 'مثال: فيلا حديثة مطلة على المارينا',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'يرجى إدخال العنوان'
                      : null,
                ),
                SizedBox(height: 16.h),

                // 7. الوصف
                _FieldLabel('الوصف'),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: _boxDecoration(
                    hint:
                    'اكتب وصفاً موجزاً لمميزات العقار والمرافق القريبة...',
                  ),
                ),
                SizedBox(height: 16.h),

                // 8. السعر + العملة
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('السعر'),
                          TextFormField(
                            controller: _priceController,
                            keyboardType:
                            const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            decoration: _boxDecoration(hint: '450000'),
                            validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      flex: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('العملة'),
                          Container(
                            height: 48.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              _currencyCode,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // 9. المساحة (م²) + الغرف + الحمامات
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('المساحة (م²)'),
                          TextFormField(
                            controller: _areaController,
                            keyboardType:
                            const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            decoration: _boxDecoration(hint: '320'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('الغرف'),
                          TextFormField(
                            controller: _bedroomsController,
                            keyboardType: TextInputType.number,
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            decoration: _boxDecoration(hint: '4'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FieldLabel('الحمامات'),
                          TextFormField(
                            controller: _bathroomsController,
                            keyboardType: TextInputType.number,
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            decoration: _boxDecoration(hint: '3'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // 10. إحداثيات الموقع
                _FieldLabel('إحداثيات الموقع'),
                InkWell(
                  onTap: _pickLocationDialog,
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 13.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: AppColors.primary,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            'تحديد الموقع على الخريطة',
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          _latitude != null && _longitude != null
                              ? '${_latitude!.toStringAsFixed(3)}, ${_longitude!.toStringAsFixed(3)}'
                              : '',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 22.h),

                // 11. زر نشر العقار
                SizedBox(
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: _isUploadingAndSaving ? null : _submitProperty,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: _isUploadingAndSaving
                        ? SizedBox(
                      width: 22.w,
                      height: 22.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                        : Text(
                      'نشر العقار',
                      style: TextStyle(
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _boxDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 12.5.sp,
        color: AppColors.textSecondary,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 7.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _ListingSegmentButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ListingSegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 40.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5.sp,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}