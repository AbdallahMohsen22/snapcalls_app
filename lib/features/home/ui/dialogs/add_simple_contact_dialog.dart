import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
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
              title: context.tr.ErrorHandler_success,
              description: context.tr.contactAddedSuccessfully,
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addContactError: (message) {
            context.defaultSnackBar(
              title: context.tr.error,
              description: message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      child: BlocBuilder<ContactsCubit, contacts_state.ContactsState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            addContactLoading: () => true,
            orElse: () => false,
          );

          return AppDialog(
            title: context.tr.addToContacts,
            icon: Icon(
              Icons.person_add_alt_1,
              color: AppColors.primaryColor,
              size: 20.r,
            ),
            actions: AppDialogActions(
              confirmLabel: context.tr.save,
              onConfirm: isLoading ? null : _saveContact,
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
                  AppFieldLabel(context.tr.firstName),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _firstNameController,
                    hintText: context.tr.firstName,
                    validator: (v) => v!.isEmpty ? context.tr.firstName : null,
                  ),
                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.lastName),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _lastNameController,
                    hintText: context.tr.lastName,
                    validator: (v) => v!.isEmpty ? context.tr.lastName : null,
                  ),
                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.phoneNumber),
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
                    validator: (v) =>
                        v!.isEmpty ? context.tr.phoneNumber : null,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16.r,
                        color: AppColors.textMuted,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          context.tr.contactInformation,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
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
