import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_state.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_avatar_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/snap_calls_brand_header.dart';
import 'package:snapcalls_app/features/safety/data/models/blocked_user_model.dart';
import 'package:snapcalls_app/features/safety/ui/safety_actions.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';

/// Contact profile: avatar, phone/email, Call / Message / Schedule actions
/// and the most recent calls with this person.
///
/// Route arguments: `user` (any user-like model exposing id, name, avatar,
/// phone, email, bio) and optionally `callId` to also show that call's
/// details.
class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  static const _recentCallsLimit = 3;

  bool _didInit = false;
  int? _recentCallsForUserId;
  Future<List<CallSessionResponseModel>>? _recentCalls;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // CallsCubit is a shared, app-wide singleton (provided once at the app
    // root) - a local BlocProvider here would close that shared instance
    // the moment this screen is popped, breaking calling from every other
    // screen. Just trigger the one-off fetch on the ambient instance,
    // guarded so it only runs once per screen instance.
    if (_didInit) return;
    _didInit = true;
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final callId = args?['callId'] as int?;
    if (callId != null) {
      context.read<CallsCubit>().getCallDetails(callId);
    }
  }

  /// Last calls with [userId], newest first. Read straight from the
  /// repository (first history page) rather than through the shared
  /// [CallsCubit], so the Calls tab's state isn't replaced.
  Future<List<CallSessionResponseModel>> _loadRecentCalls(int userId) async {
    final history = await di<CallRepository>().getCallHistory();
    final calls =
        history.data
            .where((c) => c.callerId == userId || c.receiverId == userId)
            .toList()
          ..sort(
            (a, b) => (_callTime(b) ?? DateTime(0)).compareTo(
              _callTime(a) ?? DateTime(0),
            ),
          );
    return calls.take(_recentCallsLimit).toList();
  }

  static DateTime? _callTime(CallSessionResponseModel call) =>
      call.session?.startTime ??
      call.session?.startedAt ??
      call.session?.createdAt;

  static String _resolveAvatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return '';
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  Future<void> _startCall(BuildContext context, dynamic user) async {
    final String name = user?.name ?? context.tr.defaultUserName;
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: name,
    );
    if (options == null || !context.mounted) return;
    await context.read<CallsCubit>().startCallSession(
      receiverId: user.id as int,
      receiverName: user?.name as String?,
      receiverAvatar: user?.avatar as String?,
      type: options.type,
      duration: options.duration,
      reason: options.reason,
    );
  }

  Future<void> _scheduleCall(BuildContext context, dynamic user) async {
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: user.id as int,
      receiverName: user?.name as String?,
      receiverAvatarUrl: _resolveAvatarUrl(user?.avatar as String?),
    );
    if (scheduled && context.mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  void _openChat(BuildContext context, dynamic user) {
    if (user?.id == null) return;
    context.read<ChatCubit>().createChat(
      participantIds: [user.id as int],
      description: context.tr.privateChatDescription,
    );
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final dynamic passedUser = args?['user'];
    final int? passedUserId = passedUser?.id as int?;
    final bool isOwnProfile =
        passedUserId != null &&
        passedUserId == di<AuthRepository>().userNotifier.value?.id;

    return BlocProvider(
      create: (context) => di<ChatCubit>(),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leadingWidth: 64.w,
          leading: Center(
            child: GlassIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onTap: () => Navigator.maybePop(context),
            ),
          ),
          title: const SnapCallsBrandHeader(),
          actions: [
            if (passedUserId != null && !isOwnProfile)
              SafetyMenuButton(
                user: BlockedUserModel(
                  id: passedUserId,
                  name: passedUser?.name as String?,
                  avatar: passedUser?.avatar as String?,
                ),
              ),
            SizedBox(width: 8.w),
          ],
        ),
        body: GlowBackground(
          child: BlocListener<ChatCubit, ChatState>(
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
              // Only the call-details states affect this screen; starting a
              // call from here must not rebuild the body away.
              buildWhen: (previous, current) => current.maybeMap(
                callDetailsLoading: (_) => true,
                callDetailsSuccess: (_) => true,
                callDetailsError: (_) => true,
                orElse: () => false,
              ),
              builder: (context, state) {
                return state.maybeWhen(
                  callDetailsLoading: () => const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accentCyan,
                    ),
                  ),
                  callDetailsError: (message) => Center(
                    child: Text(
                      message,
                      style: const TextStyle(color: AppColors.errorColor),
                    ),
                  ),
                  callDetailsSuccess: (callSession) =>
                      _buildProfileBody(context, callSession, passedUser),
                  orElse: () => _buildProfileBody(context, null, passedUser),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileBody(
    BuildContext context,
    CallSessionResponseModel? callSession,
    dynamic passedUser,
  ) {
    final dynamic user =
        callSession?.receiver ?? callSession?.caller ?? passedUser;
    final int? userId = user?.id as int?;
    final String name = (user?.name as String?)?.trim().isNotEmpty == true
        ? user.name as String
        : context.tr.userNamePlaceholder;
    final String? bio = user?.bio as String?;
    final String? phone = user?.phone as String?;
    final String? email = user?.email as String?;
    final bool isBlocked = context.select<BlockedUsersCubit, bool>(
      (cubit) => cubit.state.isBlocked(userId),
    );

    if (userId != null && userId != _recentCallsForUserId) {
      _recentCallsForUserId = userId;
      _recentCalls = _loadRecentCalls(userId);
    }

    return SafeArea(
      child: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 32.h),
        children: [
          Center(
            child: CallAvatarRing(
              avatarUrl: _resolveAvatarUrl(user?.avatar as String?),
              size: 130,
              active: true,
            ),
          ),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          if (bio != null && bio.trim().isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              bio,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, color: AppColors.textMuted),
            ),
          ],
          SizedBox(height: 20.h),
          _InfoCard(
            icon: Icons.call_rounded,
            label: context.tr.phoneNumber,
            value: phone?.isNotEmpty == true ? phone! : context.tr.notAvailable,
            // Phone numbers stay left-to-right in every locale.
            valueDirection: TextDirection.ltr,
          ),
          if (email != null && email.isNotEmpty) ...[
            SizedBox(height: 10.h),
            _InfoCard(
              icon: Icons.alternate_email_rounded,
              label: context.tr.email,
              value: email,
              valueDirection: TextDirection.ltr,
            ),
          ],
          SizedBox(height: 16.h),
          if (userId != null && isBlocked)
            _BlockedNotice(
              onUnblock: () => unblockUser(context, userId: userId, name: name),
            )
          else if (userId != null) ...[
            GradientButton(
              label: context.tr.call,
              icon: Icons.call_rounded,
              height: 58,
              onPressed: () => _startCall(context, user),
              textStyle: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _OutlinePillButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: context.tr.profileMessage,
                    color: AppColors.accentCyan,
                    onTap: () => _openChat(context, user),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _OutlinePillButton(
                    icon: Icons.calendar_month_rounded,
                    label: context.tr.scheduleCall,
                    color: AppColors.accentPurple,
                    onTap: () => _scheduleCall(context, user),
                  ),
                ),
              ],
            ),
          ],
          if (callSession != null) ...[
            SizedBox(height: 20.h),
            _CallDetailsCard(callSession: callSession),
          ],
          if (_recentCalls != null) ...[
            SizedBox(height: 20.h),
            _RecentCallsCard(
              future: _recentCalls!,
              currentUserId: di<AuthRepository>().userNotifier.value?.id,
            ),
          ],
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Pieces
// -----------------------------------------------------------------------------

/// Glass card with a label/value pair and a tinted icon at the end.
class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    this.valueDirection,
  });

  final IconData icon;
  final String label;
  final String value;
  final TextDirection? valueDirection;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 18,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  textDirection: valueDirection,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Icon(icon, color: AppColors.accentCyan, size: 24.sp),
        ],
      ),
    );
  }
}

/// Dark pill with a colored outline + glow (Message / Schedule call).
class _OutlinePillButton extends StatelessWidget {
  const _OutlinePillButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18.r);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.18), blurRadius: 14),
        ],
      ),
      child: Material(
        color: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: color.withValues(alpha: 0.8), width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(borderRadius: radius),
          child: SizedBox(
            height: 52.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 20.sp),
                  SizedBox(width: 8.w),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Details of the specific call this profile was opened from.
class _CallDetailsCard extends StatelessWidget {
  const _CallDetailsCard({required this.callSession});

  final CallSessionResponseModel callSession;

  @override
  Widget build(BuildContext context) {
    final session = callSession.session;
    String formatTime(DateTime? time) => time == null
        ? context.tr.unknownValue
        : DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).add_jm().format(time.toLocal());

    return GlassCard(
      radius: 18,
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: context.tr.callDetails),
          _DetailRow(label: context.tr.statusLabel, value: callSession.status),
          _DetailRow(
            label: context.tr.startTime,
            value: formatTime(session?.startTime ?? session?.startedAt),
          ),
          _DetailRow(
            label: context.tr.endTime,
            value: formatTime(session?.endedAt),
          ),
          _DetailRow(
            label: context.tr.callDuration,
            value:
                "${callSession.durationSeconds ?? 0} ${context.tr.secondsUnit}",
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textMuted),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Recent calls" card: the last few calls with this contact.
class _RecentCallsCard extends StatelessWidget {
  const _RecentCallsCard({required this.future, required this.currentUserId});

  final Future<List<CallSessionResponseModel>> future;
  final int? currentUserId;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: EdgeInsets.fromLTRB(12.w, 14.h, 12.w, 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: SectionHeader(title: context.tr.profileRecentCalls),
          ),
          FutureBuilder<List<CallSessionResponseModel>>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accentCyan,
                      strokeWidth: 2,
                    ),
                  ),
                );
              }
              final calls = snapshot.data ?? const [];
              if (snapshot.hasError || calls.isEmpty) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  child: Text(
                    context.tr.noCallsYet,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textMuted,
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  for (final call in calls) ...[
                    _RecentCallRow(call: call, currentUserId: currentUserId),
                    if (call != calls.last) SizedBox(height: 8.h),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RecentCallRow extends StatelessWidget {
  const _RecentCallRow({required this.call, required this.currentUserId});

  final CallSessionResponseModel call;
  final int? currentUserId;

  String _dayLabel(BuildContext context, DateTime time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(time.year, time.month, time.day);
    final diff = today.difference(day).inDays;
    if (diff == 0) return context.tr.dateToday;
    if (diff == 1) return context.tr.dateYesterday;
    return DateFormat.MMMd(
      Localizations.localeOf(context).toString(),
    ).format(time);
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = call.type == 'video';
    final isOutgoing = call.callerId == currentUserId;
    final isMissed = const {
      'missed',
      'rejected',
      'cancelled',
      'no_answer',
    }.contains(call.status);
    final time =
        (call.session?.startTime ??
                call.session?.startedAt ??
                call.session?.createdAt)
            ?.toLocal();
    final seconds = call.durationSeconds ?? 0;
    final minutes = (seconds / 60).ceil();

    final directionIcon = isMissed
        ? Icons.call_missed_rounded
        : isOutgoing
        ? Icons.call_made_rounded
        : Icons.call_received_rounded;
    final directionColor = isMissed
        ? AppColors.reject
        : isOutgoing
        ? AppColors.accept
        : AppColors.accentCyan;

    return Material(
      color: AppColors.background.withValues(alpha: 0.55),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14.r),
        onTap: () => context.pushNamed(callDetailsPageRoute, arguments: call),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          child: Row(
            children: [
              Icon(
                isVideo ? Icons.videocam_rounded : directionIcon,
                color: isVideo ? const Color(0xFF9B8CFF) : directionColor,
                size: 20.sp,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      time == null
                          ? context.tr.unknownValue
                          : '${_dayLabel(context, time)}  •  ${DateFormat.Hm().format(time)}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      isVideo
                          ? context.tr.callTypeVideoCall
                          : context.tr.callTypeVoiceCall,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (seconds > 0)
                Text(
                  '$minutes ${context.tr.minutesUnit}',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              SizedBox(width: 6.w),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                color: AppColors.textMuted,
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shown instead of Call / Message / Schedule on a blocked user's profile.
class _BlockedNotice extends StatelessWidget {
  const _BlockedNotice({required this.onUnblock});

  final VoidCallback onUnblock;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 18,
      borderColor: AppColors.reject.withValues(alpha: 0.5),
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          const IconBadge(icon: Icons.block_rounded, color: AppColors.reject),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              context.tr.youBlockedThisUser,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp),
            ),
          ),
          SizedBox(width: 8.w),
          TextButton(onPressed: onUnblock, child: Text(context.tr.unblockUser)),
        ],
      ),
    );
  }
}
