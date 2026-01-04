import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/update_profile_cubit/update_profile_cubit.dart';
import 'package:snapcalls_app/cubits/update_profile_cubit/update_profile_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

class UpdateProfileView extends StatefulWidget {
  const UpdateProfileView({super.key});

  @override
  State<UpdateProfileView> createState() => _UpdateProfileViewState();
}

class _UpdateProfileViewState extends State<UpdateProfileView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  String? _avatarPath;
  String? _avatarUrl;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = await di<AuthRepository>().getUserData();
    if (user != null) {
      setState(() {
        _nameController.text = user.name;
        _emailController.text = user.email;
        _phoneController.text = user.phone;
        _avatarUrl = user.avatar;
      });
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _avatarPath = image.path;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UpdateProfileCubit, UpdateProfileState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (response) async {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  response.message ?? "Profile updated successfully",
                ),
                backgroundColor: Colors.green,
              ),
            );

            // Update cached user data
            final authRepo = di<AuthRepository>();
            final currentUser = await authRepo.getUserData();
            if (currentUser != null && response.data != null) {
              final updatedUser = currentUser.copyWith(
                id: response.data!.id,
                name: response.data!.name,
                email: response.data!.email,
                phone: response.data!.phone,
                avatar: response.data!.avatar,
                fcmToken: response.data!.fcmToken,
                updatedAt: response.data!.updatedAt,
              );
              final token = await authRepo.getToken();
              if (token != null) {
                await authRepo.saveUserData(updatedUser, token);
              }
            }
          },
          error: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.red,
              ),
            );
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                title: context.tr.personal_details,
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    children: [
                      _buildAvatarSection(),
                      hGap25,
                      _buildFields(),
                      hGap30,
                      _buildSubmitButton(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return GestureDetector(
      onTap: _pickImage,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 50.r,
            backgroundColor: AppColors.primaryColor.withValues(alpha: 0.1),
            backgroundImage: _avatarPath != null
                ? FileImage(File(_avatarPath!))
                : (_avatarUrl != null && _avatarUrl!.isNotEmpty)
                ? NetworkImage(
                        _avatarUrl!.startsWith('http')
                            ? _avatarUrl!
                            : "https://snapcall.coddiv.com/$_avatarUrl",
                      )
                      as ImageProvider
                : null,
            child:
                (_avatarPath == null &&
                    (_avatarUrl == null || _avatarUrl!.isEmpty))
                ? Icon(Icons.person, size: 50.r, color: AppColors.primaryColor)
                : null,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(4.r),
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.camera_alt, color: Colors.white, size: 20.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFields() {
    return Column(
      children: [
        CustomFormField(
          controller: _nameController,
          label: context.tr.name,
          keyboardType: TextInputType.name,
          nextAction: TextInputAction.next,
          stream: const Stream.empty(),
        ),
        hGap15,
        CustomFormField(
          controller: _emailController,
          label: context.tr.email,
          keyboardType: TextInputType.emailAddress,
          nextAction: TextInputAction.next,
          stream: const Stream.empty(),
        ),
        hGap15,
        CustomFormField(
          controller: _phoneController,
          label: context.tr.phone,
          keyboardType: TextInputType.phone,
          nextAction: TextInputAction.next,
          stream: const Stream.empty(),
        ),
        hGap15,
        CustomFormField(
          controller: _currentPasswordController,
          label: context.tr.oldPassword,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.next,
          obscureText: true,
          stream: const Stream.empty(),
        ),
        hGap15,
        CustomFormField(
          controller: _newPasswordController,
          label: context.tr.newPassword,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.next,
          obscureText: true,
          stream: const Stream.empty(),
        ),
        hGap15,
        CustomFormField(
          controller: _confirmPasswordController,
          label: context.tr.confirmPassword,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.done,
          obscureText: true,
          stream: const Stream.empty(),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          height: 50.h,
          child: ElevatedButton(
            onPressed: state.maybeWhen(
              loading: () => null,
              orElse: () => _submitUpdate,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: state.maybeWhen(
              loading: () => SizedBox(
                height: 20.h,
                width: 20.h,
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
              orElse: () => Text(
                context.tr.updateProfile,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _submitUpdate() {
    final name = _nameController.text;
    final email = _emailController.text;
    final phone = _phoneController.text;
    final currentPassword = _currentPasswordController.text;
    final password = _newPasswordController.text;
    final passwordConfirmation = _confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Name, email and phone are required"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (password.isNotEmpty && password != passwordConfirmation) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr.passwordsDoNotMatch),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    context.read<UpdateProfileCubit>().updateProfile(
      name: name,
      email: email,
      phone: phone,
      currentPassword: currentPassword,
      password: password,
      passwordConfirmation: passwordConfirmation,
      avatarPath: _avatarPath,
    );
  }
}
