import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/safety/data/safety_repository.dart';
import 'package:snapcalls_app/features/safety/ui/safety_actions.dart';

/// Clears the signed-in session on this device and returns to the login
/// screen. Optionally calls server /api/logout when [callServerLogout] is true.
Future<void> signOutLocally(
  BuildContext context, {
  bool callServerLogout = false,
}) async {
  if (callServerLogout) {
    try {
      await di<AuthRepository>().logout();
    } catch (_) {
      await di<AuthRepository>().clearUserData();
    }
  } else {
    await di<AuthRepository>().clearUserData();
  }
  await CacheHelper.removeSecuredData(CacheConstants.fcmToken);
  await CacheHelper.removeData(CacheConstants.rememberMe);
  if (!context.mounted) return;
  context.read<BlockedUsersCubit>().clear();
  context.pushNamedAndRemoveUntil(loginPageRoute, predicate: (route) => false);
}

/// Settings → Delete account: explains what is deleted, asks for
/// confirmation, deletes the account on the server, then signs out.
/// Required for apps with account creation (App Store Guideline 5.1.1(v)).
Future<void> showDeleteAccountDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _DeleteAccountDialog(),
  );
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  bool _deleting = false;

  Future<void> _delete() async {
    setState(() => _deleting = true);
    try {
      await di<SafetyRepository>().deleteAccount();
      if (!mounted) return;
      final navigator = Navigator.of(context);
      final message = context.tr.accountDeleted;
      navigator.pop();
      final appContext = navigator.context;
      await signOutLocally(appContext);
      if (appContext.mounted) appContext.showSuccessSnackBar(message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _deleting = false);
      context.showErrorSnackBar(safetyErrorMessage(context, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_deleting,
      child: AppDialog(
        title: context.tr.deleteAccountTitle,
        showCloseButton: !_deleting,
        icon: Icon(
          Icons.delete_forever_rounded,
          color: AppColors.reject,
          size: 22.r,
        ),
        actions: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _deleting ? null : () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size.fromHeight(48.h),
                  shape: const StadiumBorder(),
                ),
                child: Text(context.tr.cancel),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GradientButton(
                label: context.tr.deleteAccountConfirm,
                color: AppColors.reject,
                height: 48,
                isLoading: _deleting,
                onPressed: _deleting ? null : _delete,
              ),
            ),
          ],
        ),
        child: Text(
          context.tr.deleteAccountMessage,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14.sp,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}
