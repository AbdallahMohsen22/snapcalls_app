import 'dart:convert';
import 'dart:io';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart' as categories;
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart' as contacts_state;
import 'package:snapcalls_app/features/contacts/data/models/add_contact_request_body.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class AddContactWithImageDialog extends StatefulWidget {
  const AddContactWithImageDialog({super.key});

  @override
  State<AddContactWithImageDialog> createState() => _AddContactWithImageDialogState();
}

class _AddContactWithImageDialogState extends State<AddContactWithImageDialog> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _notesController = TextEditingController();
  
  String? _selectedCategoryId;
  File? _selectedImage;
  String _selectedCountryCode = '+966';
  bool isEmergency = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveContact() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedCategoryId == null) {
        context.defaultSnackBar(
          title: "خطأ",
          description: "يرجى اختيار القسم",
          type: ToastificationType.error,
        );
        return;
      }

      if (mounted) {
        context.read<ContactsCubit>().addContact(
          name: "${_firstNameController.text}${_lastNameController.text}".trim(),
          categoryId: _selectedCategoryId!,
          phone: "$_selectedCountryCode${_phoneController.text}",
          email: _emailController.text,
          notes: _notesController.text,
          avatar: _selectedImage,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContactsCubit, contacts_state.ContactsState>(
      listener: (context, state) {
        state.maybeWhen(
          addContactSuccess: (response) {
            context.defaultSnackBar(
              title: "نجاح",
              description: "تم إضافة جهة الاتصال بنجاح",
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addContactError: (message) {
            context.defaultSnackBar(
              title: "خطأ",
              description: message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("اضف الى جهات اتصالك", 
                        style: TextStyle(
                          fontSize: 16.sp, 
                          fontWeight: FontWeight.bold, 
                          color: AppColors.primaryColor
                        )
                      ),
                      BlocBuilder<ContactsCubit, contacts_state.ContactsState>(
                        builder: (context, state) {
                          final isLoading = state.maybeWhen(
                            addContactLoading: () => true,
                            orElse: () => false,
                          );
                          return ElevatedButton(
                            onPressed: isLoading ? null : _saveContact,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryColor,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                              minimumSize: Size(50.w, 36.h),
                            ),
                            child: isLoading 
                              ? SizedBox(
                                  width: 20.w,
                                  height: 20.w,
                                  child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                )
                              : Text("حفظ", 
                                  style: TextStyle(
                                    color: Colors.white, 
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 14.sp
                                  )
                                ),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),

                  // Image Picker
                  Center(
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: Colors.grey.shade300),
                          image: _selectedImage != null 
                            ? DecorationImage(image: FileImage(_selectedImage!), fit: BoxFit.cover)
                            : null,
                        ),
                        child: _selectedImage == null 
                          ? Icon(Icons.add_a_photo_outlined, size: 40.r, color: Colors.grey.shade400)
                          : null,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                  _buildLabel("القسم"),
                  SizedBox(height: 8.h),
                  BlocBuilder<ContactCategoriesCubit, categories.ContactCategoriesState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loaded: (categoriesList) {
                          return DropdownButtonFormField<String>(
                            value: _selectedCategoryId,
                            hint: Text("اختر القسم", style: TextStyle(fontSize: 12.sp)),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            items: categoriesList.map((category) {
                              return DropdownMenuItem<String>(
                                value: category.id.toString(),
                                child: Text(category.name ?? "", style: TextStyle(fontSize: 14.sp)),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedCategoryId = value;
                              });
                            },
                            validator: (value) => value == null ? "يرجى اختيار القسم" : null,
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator()),
                        orElse: () => Text("فشل تحميل الأقسام", style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                      );
                    },
                  ),

                  SizedBox(height: 16.h),
                  _buildLabel("الاسم الاول"),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _firstNameController,
                    hintText: "الالسم الاول", 
                    fillColor: Colors.white, 
                    borderColor: Colors.grey.shade300,
                    validator: (value) => value == null || value.isEmpty ? "يرجى إدخال الاسم الأول" : null,
                  ),

                  SizedBox(height: 16.h),
                  _buildLabel("الاسم الاخير"),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _lastNameController,
                    hintText: "الالسم الاخير", 
                    fillColor: Colors.white, 
                    borderColor: Colors.grey.shade300,
                    validator: (value) => value == null || value.isEmpty ? "يرجى إدخال الاسم الأخير" : null,
                  ),

                  SizedBox(height: 16.h),
                  _buildLabel(S.of(context).phoneNumber),
                  SizedBox(height: 8.h),
                  _buildPhoneField(),

                  SizedBox(height: 16.h),
                  _buildLabel(S.of(context).email),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _emailController,
                    hintText: "example@mail.com",
                    keyboardType: TextInputType.emailAddress,
                    fillColor: Colors.white,
                    borderColor: Colors.grey.shade300,
                    validator: (value) => value == null || value.isEmpty ? S.of(context).pleaseEnterYourEmail : null,
                  ),

                  SizedBox(height: 16.h),
                  _buildLabel("ملاحظات"),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _notesController,
                    hintText: "ملاحظات",
                    maxLines: 3,
                    fillColor: Colors.white,
                    borderColor: Colors.grey.shade300
                  ),

                  SizedBox(height: 20.h),
                  // Row(
                  //   children: [
                  //     Text("اضف الى الطوارئ", style: TextStyle(color: Colors.red, fontWeight: FontWeight.normal, fontSize: 12.sp)),
                  //     SizedBox(width: 12.w),
                  //     GestureDetector(
                  //       onTap: () {
                  //         setState(() {
                  //           isEmergency = !isEmergency;
                  //         });
                  //       },
                  //       child: Container(
                  //         width: 20.w, height: 20.w,
                  //         decoration: BoxDecoration(
                  //           border: Border.all(color: Colors.red, width: 2),
                  //           borderRadius: BorderRadius.circular(6.r),
                  //           color: isEmergency ? Colors.red : Colors.transparent,
                  //         ),
                  //         child: isEmergency ? Icon(Icons.check, size: 16.sp, color: Colors.white) : null,
                  //       ),
                  //     )
                  //   ],
                  // ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(text, style: TextStyle(color: Colors.grey, fontSize: 13.sp)),
    );
  }

  Widget _buildPhoneField() {
    return CustomFormField(
      controller: _phoneController,
      nextAction: TextInputAction.next,
      keyboardType: TextInputType.number,
      postIcon: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
        child: SvgPicture.asset(
          Assets.svgsPhone,
          height: 20.h,
          width: 20.w,
        ),
      ),
      preIcon: CountryCodePicker(
        initialSelection: 'SA',
        favorite: const ['966', 'SA'],
        onChanged: (code) {
          _selectedCountryCode = code.dialCode ?? '+966';
        },
        textStyle: TextStyle(fontSize: 12.sp),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return S.of(context).pleaseEnterYourPhoneNumber;
        }
        return null;
      },
      fillColor: Colors.white,
      borderColor: Colors.grey.shade300,
    );
  }
}