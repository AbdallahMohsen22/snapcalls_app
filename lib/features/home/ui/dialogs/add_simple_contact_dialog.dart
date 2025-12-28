import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart'
    as contacts_state;
import 'package:toastification/toastification.dart';

class AddSimpleContactDialog extends StatefulWidget {
  const AddSimpleContactDialog({super.key});

  @override
  State<AddSimpleContactDialog> createState() => _AddSimpleContactDialogState();
}

class _AddSimpleContactDialogState extends State<AddSimpleContactDialog> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedCountryCode = '+966';

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveContact() {
    if (_formKey.currentState!.validate()) {
      context.read<ContactsCubit>().addContact(
        name: "${_firstNameController.text} ${_lastNameController.text}".trim(),
        categoryId: "1", // Default category or could be improved
        phone: "$_selectedCountryCode${_phoneController.text}",
        email: "", // Not provided in simple dialog
        notes: "",
      );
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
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
                      Text(
                        "اضف الى جهات اتصالك",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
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
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 24.w,
                                vertical: 8.h,
                              ),
                              minimumSize: Size(50.w, 36.h),
                            ),
                            child: isLoading
                                ? SizedBox(
                                    width: 20.w,
                                    height: 20.w,
                                    child: const CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    "حفظ",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  _buildLabel("الاسم الاول"),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _firstNameController,
                    hintText: "الاسم الاول",
                    fillColor: Colors.white,
                    borderColor: Colors.grey.shade300,
                    validator: (v) => v!.isEmpty ? "مطلوب" : null,
                  ),
                  SizedBox(height: 16.h),
                  _buildLabel("الاسم الاخير"),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _lastNameController,
                    hintText: "الاسم الاخير",
                    fillColor: Colors.white,
                    borderColor: Colors.grey.shade300,
                    validator: (v) => v!.isEmpty ? "مطلوب" : null,
                  ),
                  Text(
                    "رقم الجوال",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromARGB(255, 176, 176, 176),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _phoneController,
                    nextAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    preIcon: CountryCodePicker(
                      initialSelection: 'SA',
                      favorite: const ['966', 'SA'],
                      onChanged: (code) {
                        _selectedCountryCode = code.dialCode ?? '+966';
                      },
                      textStyle: CustomTextStyle.kTextStyleF12,
                    ),
                    validator: (v) => v!.isEmpty ? "مطلوب" : null,
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      const Icon(Icons.keyboard_arrow_up, color: Colors.grey),
                      CircleAvatar(
                        backgroundImage: const NetworkImage(
                          "https://i.pravatar.cc/150?img=12",
                        ),
                        radius: 16.r,
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        "حفظ الى الجهاز و حساب جوجل",
                        style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            "دمج مع اتصال سابق",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            side: BorderSide(color: Colors.grey.shade400),
                          ),
                          child: Text(
                            "المزيد",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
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
      child: Text(
        text,
        style: TextStyle(color: Colors.grey, fontSize: 12.sp),
      ),
    );
  }
}
