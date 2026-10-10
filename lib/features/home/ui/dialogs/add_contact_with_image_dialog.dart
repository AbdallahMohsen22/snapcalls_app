import 'dart:io';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart'
    as categories;
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart'
    as contacts_state;
import 'package:snapcalls_app/generated/assets.dart';
import 'package:toastification/toastification.dart';

class AddContactWithImageDialog extends StatefulWidget {
  const AddContactWithImageDialog({super.key});

  @override
  State<AddContactWithImageDialog> createState() =>
      _AddContactWithImageDialogState();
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

  void _saveContact() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCategoryId == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.pleaseSelectSection,
        type: ToastificationType.error,
      );
      return;
    }

    context.read<ContactsCubit>().addContact(
      name: "${_firstNameController.text}${_lastNameController.text}".trim(),
      categoryId: _selectedCategoryId!,
      phone: "$_selectedCountryCode${_phoneController.text}",
      email: _emailController.text,
      notes: _notesController.text,
      avatar: _selectedImage,
    );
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
                  // Avatar picker
                  Center(
                    child: Tooltip(
                      message: context.tr.addImages,
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 92.w,
                          height: 92.w,
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(Dimensions.r20),
                            border: Border.all(color: AppColors.cardBorder),
                            image: _selectedImage != null
                                ? DecorationImage(
                                    image: FileImage(_selectedImage!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: _selectedImage == null
                              ? Icon(
                                  Icons.add_a_photo_outlined,
                                  size: 32.r,
                                  color: AppColors.textMuted,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  AppFieldLabel(context.tr.section),
                  SizedBox(height: 8.h),
                  BlocBuilder<
                    ContactCategoriesCubit,
                    categories.ContactCategoriesState
                  >(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loaded: (categoriesList) {
                          return DropdownButtonFormField<String>(
                            initialValue: _selectedCategoryId,
                            hint: Text(
                              context.tr.chooseSection,
                              style: CustomTextStyle.kFormFieldTextStyle,
                            ),
                            style: CustomTextStyle.k400RegularF14,
                            decoration: InputDecoration(
                              filled: true,
                              //fillColor: AppColors.primaryWhite,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 12.h,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Dimensions.r12,
                                ),
                                borderSide: const BorderSide(
                                  color: AppColors.borderStrong,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Dimensions.r12,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.borderStrong,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Dimensions.r12,
                                ),
                                borderSide: const BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                            ),
                            items: categoriesList.map((category) {
                              return DropdownMenuItem<String>(
                                value: category.id.toString(),
                                child: Text(
                                  category.name ?? "",
                                  style: CustomTextStyle.k400RegularF14,
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedCategoryId = value;
                              });
                            },
                            validator: (value) => value == null
                                ? context.tr.pleaseSelectSection
                                : null,
                          );
                        },
                        loading: () => Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        orElse: () => Text(
                          context.tr.failedToLoadSections,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.errorColor,
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.firstName),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _firstNameController,
                    hintText: context.tr.firstName,
                    validator: (value) => value == null || value.isEmpty
                        ? context.tr.firstName
                        : null,
                  ),

                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.lastName),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _lastNameController,
                    hintText: context.tr.lastName,
                    validator: (value) => value == null || value.isEmpty
                        ? context.tr.lastName
                        : null,
                  ),

                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.phoneNumber),
                  SizedBox(height: 8.h),
                  _buildPhoneField(context),

                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.email),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _emailController,
                    hintText: "example@mail.com",
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => value == null || value.isEmpty
                        ? context.tr.pleaseEnterYourEmail
                        : null,
                  ),

                  SizedBox(height: 16.h),
                  AppFieldLabel(context.tr.notes),
                  SizedBox(height: 8.h),
                  CustomFormField(
                    controller: _notesController,
                    hintText: context.tr.notes,
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhoneField(BuildContext context) {
    return CustomFormField(
      controller: _phoneController,
      nextAction: TextInputAction.next,
      keyboardType: TextInputType.number,
      postIcon: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
        child: SvgPicture.asset(Assets.svgsPhone, height: 20.h, width: 20.w),
      ),
      preIcon: CountryCodePicker(
        initialSelection: 'SA',
        favorite: const ['966', 'SA'],
        onChanged: (code) {
          _selectedCountryCode = code.dialCode ?? '+966';
        },
        textStyle: CustomTextStyle.k400RegularF14,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.tr.pleaseEnterYourPhoneNumber;
        }
        return null;
      },
    );
  }
}
