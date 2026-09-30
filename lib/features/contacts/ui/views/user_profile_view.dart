import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_state.dart';
import 'package:snapcalls_app/generated/l10n.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  bool _didFetchCallDetails = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // CallsCubit is a shared, app-wide singleton (provided once at the app
    // root) - a local BlocProvider here would close that shared instance
    // the moment this screen is popped, breaking calling from every other
    // screen. Just trigger the one-off fetch on the ambient instance,
    // guarded so it only runs once per screen instance.
    if (_didFetchCallDetails) return;
    _didFetchCallDetails = true;
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final callId = args?['callId'] as int?;
    if (callId != null) {
      context.read<CallsCubit>().getCallDetails(callId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final dynamic passedUser = args?['user'];

    return BlocProvider(
      create: (context) => di<ChatCubit>(),
      child: Scaffold(
        body: BlocListener<ChatCubit, ChatState>(
          listener: (context, state) {
            state.maybeWhen(
              createChatSuccess: (chat) {
                context.pushNamed(chatPageRoute, arguments: {'chat': chat});
              },
              createChatError: (message) {
                context.showErrorSnackBar(message);
              },
              orElse: () {},
            );
          },
          child: BlocBuilder<CallsCubit, CallsState>(
            builder: (context, state) {
              return state.maybeWhen(
                callDetailsLoading: () =>
                    const Center(child: CircularProgressIndicator()),
                callDetailsError: (message) => Center(child: Text(message)),
                callDetailsSuccess: (callSession) =>
                    _buildProfileBody(context, callSession, passedUser),
                orElse: () => _buildProfileBody(context, null, passedUser),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildProfileBody(
    BuildContext context,
    dynamic callSession,
    dynamic passedUser,
  ) {
    final user = callSession?.receiver ?? callSession?.caller ?? passedUser;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Custom Header
          SizedBox(
            height: 320.h,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Blue Background
                Container(
                  height: 500.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50.r),
                      bottomRight: Radius.circular(50.r),
                    ),
                  ),
                ),
                Positioned(
                  top: 90.h,
                  left: -70.w,
                  child: CircleAvatar(
                    radius: 80.r,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    child: SvgPicture.asset(Assets.svgsLeftShape),
                  ),
                ),

                Positioned(
                  bottom: 90.h,
                  right: -70.w,
                  child: CircleAvatar(
                    radius: 80.r,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    child: SvgPicture.asset(Assets.svgsLeftShape),
                  ),
                ),

                Positioned(
                  bottom: 210,
                  child: CircleAvatar(
                    radius: 80.r,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    child: SvgPicture.asset(Assets.svgsLeftShape),
                  ),
                ),

                Positioned(
                  top: 50.h,
                  right: 16.w,
                  child: IconButton(
                    icon: Icon(
                      (Intl.getCurrentLocale() == "sv" ||
                              Intl.getCurrentLocale() == "en")
                          ? Icons.arrow_forward_ios
                          : Icons.arrow_back_ios,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                // Profile Image
                Positioned(
                  bottom: -55.h,
                  child: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: user?.avatar != null && user!.avatar!.isNotEmpty
                          ? CachedNetworkImageWrapper(
                              imageUrl: user!.avatar!.startsWith('http')
                                  ? user!.avatar!
                                  : "https://snapcall.coddiv.com/${user!.avatar!}",
                              width: 120.w,
                              height: 120.h,
                              fit: BoxFit.cover,
                            )
                          : Icon(
                              Icons.person,
                              color: AppColors.primaryColor,
                              size: 24.sp,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 60.h),
          Text(
            user?.name ?? context.tr.userNamePlaceholder,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            user?.bio ?? context.tr.noBioAvailable,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textMuted),
          ),

          SizedBox(height: 20.h),

          // Action Buttons
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  Icons.chat_bubble_outline,
                  S.of(context).chat,
                  onTap: () {
                    if (user?.id != null) {
                      context.read<ChatCubit>().createChat(
                        participantIds: [user!.id],
                        description: context.tr.privateChatDescription,
                      );
                    }
                  },
                ),
                // SizedBox(width: 10.w),
                // _buildActionButton(Icons.videocam_outlined, "فيديو"),
                // SizedBox(width: 10.w),
                // _buildActionButton(Icons.call_outlined, "اتصال"),
              ],
            ),
          ),

          if (callSession != null) ...[
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.tr.callDetails,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F6FA),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildDetailRow(context.tr.statusLabel, callSession.status),
                        _buildDetailRow(
                          context.tr.startTime,
                          callSession.session?.startTime?.toString() ??
                              context.tr.unknownValue,
                        ),
                        _buildDetailRow(
                          context.tr.endTime,
                          callSession.session?.endedAt?.toString() ??
                              context.tr.unknownValue,
                        ),
                        _buildDetailRow(
                          context.tr.callDuration,
                          "${callSession.durationSeconds ?? 0} ${context.tr.secondsUnit}",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            SizedBox(height: 30.h),
            // Bio Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).bio,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F6FA),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Text(
                      user?.bio ?? S.of(context).noBioAvailable,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        height: 1.5,
                        fontSize: 14.sp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          SizedBox(height: 30.h),
          // Contact Info Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).contactInformation,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F6FA),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildDetailRow(
                        S.of(context).email,
                        user?.email ?? S.of(context).notAvailable,
                      ),
                      _buildDetailRow(
                        S.of(context).phoneNumber,
                        user?.phone ?? S.of(context).notAvailable,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30.h),
          // Schedule Call Button
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                final result = await showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider(
                    create: (context) => di<ScheduledCubit>(),
                    child: ScheduleCallDialog(receiverId: user.id),
                  ),
                );
                if (result == true && context.mounted) {
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  );
                }
              },
              icon: SvgPicture.asset(
                Assets.svgsActiveScheduled,
                height: 20.h,
              ),
              label: Text(S.of(context).scheduleCall),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
                side: const BorderSide(color: AppColors.primaryColor),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                textStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$label:",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label, {
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(width: 5.w),
              Icon(icon, color: AppColors.primaryColor, size: 20.sp),
            ],
          ),
        ),
      ),
    );
  }
}
