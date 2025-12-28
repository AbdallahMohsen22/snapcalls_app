import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart';
import 'package:toastification/toastification.dart';

class AddCategoryDialog extends StatefulWidget {
  const AddCategoryDialog({super.key});

  @override
  State<AddCategoryDialog> createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends State<AddCategoryDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveCategory() {
    if (_formKey.currentState!.validate()) {
      context.read<ContactCategoriesCubit>().addCategory(
        _nameController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContactCategoriesCubit, ContactCategoriesState>(
      listener: (context, state) {
        state.maybeWhen(
          addSuccess: () {
            context.defaultSnackBar(
              title: "نجاح",
              description: "تم إضافة الفئة بنجاح",
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addError: (message) {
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
                      "أضف فئة جديدة",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    BlocBuilder<ContactCategoriesCubit, ContactCategoriesState>(
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          addLoading: () => true,
                          orElse: () => false,
                        );
                        return ElevatedButton(
                          onPressed: isLoading ? null : _saveCategory,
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
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "اسم الفئة",
                    style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                  ),
                ),
                SizedBox(height: 8.h),
                CustomFormField(
                  controller: _nameController,
                  hintText: "مثلاً: العمل، العائلة...",
                  fillColor: Colors.white,
                  borderColor: Colors.grey.shade300,
                  validator: (v) => v!.isEmpty ? "مطلوب" : null,
                  nextAction: TextInputAction.done,
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
