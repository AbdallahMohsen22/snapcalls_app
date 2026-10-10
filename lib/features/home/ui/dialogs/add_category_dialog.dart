import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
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
              title: context.tr.ErrorHandler_success,
              description: context.tr.addNewCategory,
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addError: (message) {
            context.defaultSnackBar(
              title: context.tr.error,
              description: message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      child: BlocBuilder<ContactCategoriesCubit, ContactCategoriesState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            addLoading: () => true,
            orElse: () => false,
          );

          return AppDialog(
            title: context.tr.addNewCategory,
            icon: Icon(
              Icons.category_outlined,
              color: AppColors.primaryColor,
              size: 20.r,
            ),
            actions: AppDialogActions(
              confirmLabel: context.tr.save,
              onConfirm: isLoading ? null : _saveCategory,
              cancelLabel: context.tr.cancel,
              onCancel: isLoading ? null : () => Navigator.pop(context),
              isLoading: isLoading,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppFieldLabel(context.tr.categoryName),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _nameController,
                    hintText: context.tr.categoryNameHint,
                    validator: (v) =>
                        v!.isEmpty ? context.tr.categoryName : null,
                    nextAction: TextInputAction.done,
                    autofocus: true,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
