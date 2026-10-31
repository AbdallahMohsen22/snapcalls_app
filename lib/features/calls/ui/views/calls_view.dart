import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';

class CallsView extends StatefulWidget {
  const CallsView({super.key});

  @override
  State<CallsView> createState() => _CallsViewState();
}

class _CallsViewState extends State<CallsView> {
  @override
  void initState() {
    super.initState();
    // CallsCubit is a shared, app-wide singleton (provided once at the app
    // root) - wrapping it in a local BlocProvider here would close that
    // shared instance the moment this screen is popped, breaking calling
    // from every other screen. Just trigger the fetch on the ambient one.
    context.read<CallsCubit>().getCallHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Builder(
          builder: (context) {
            return RefreshIndicator(
              onRefresh: () =>
                  context.read<CallsCubit>().getCallHistory(isRefresh: true),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  const CustomSliverAppBar(),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                context.tr.calls,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              // Text(
                              //   context.tr.viewAll,
                              //   style: TextStyle(
                              //     color: AppColors.textMuted,
                              //     fontSize: 12.sp,
                              //   ),
                              // ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                        ],
                      ),
                    ),
                  ),

                  BlocBuilder<CallsCubit, CallsState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () => const SliverFillRemaining(
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        error: (message) => SliverFillRemaining(
                          hasScrollBody: false,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 100.h),
                            child: Center(
                              child: EmptyStateView.error(
                                title: context.tr.somethingWentWrong,
                                message: message,
                                actionLabel: context.tr.tryAgain,
                                onAction: () =>
                                    context.read<CallsCubit>().getCallHistory(),
                              ),
                            ),
                          ),
                        ),
                        loaded: (calls) {
                          if (calls.isEmpty) {
                            return SliverFillRemaining(
                              hasScrollBody: false,
                              child: Padding(
                                // Clear of the floating nav bar.
                                padding: EdgeInsets.only(bottom: 100.h),
                                child: Center(
                                  child: EmptyStateView(
                                    icon: Icons.phone_in_talk_rounded,
                                    title: context.tr.emptyCallsTitle,
                                    message: context.tr.emptyCallsMessage,
                                  ),
                                ),
                              ),
                            );
                          }
                          return SliverPadding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            sliver: SliverList.separated(
                              itemCount: calls.length,
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 12.h),
                              itemBuilder: (context, index) {
                                final call = calls[index];
                                final isMissed = call.status == 'missed';
                                final isVideo = call.type == 'video';
                                final startTime = call.session?.startTime
                                    ?.toLocal();
                                final timeStr = startTime != null
                                    ? "${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}"
                                    : '';
                                final dateStr = startTime != null
                                    ? "${startTime.day}/${startTime.month}/${startTime.year}"
                                    : '';

                                return GestureDetector(
                                  onTap: () {
                                    context.pushNamed(
                                      callDetailsPageRoute,
                                      arguments: call,
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(16.r),
                                    decoration: BoxDecoration(
                                      gradient: AppColors.cardGradient,
                                      borderRadius: BorderRadius.circular(20.r),
                                      border: Border.all(
                                        color: isMissed
                                            ? AppColors.errorColor.withValues(
                                                alpha: 0.25,
                                              )
                                            : AppColors.cardBorder,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: isMissed
                                              ? AppColors.errorColor.withValues(
                                                  alpha: 0.08,
                                                )
                                              : AppColors.accentPurple
                                                    .withValues(alpha: 0.08),
                                          blurRadius: 14,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            _buildUserAvatar(
                                              call.caller?.name ??
                                                  context.tr.callerLabel,
                                              call.caller?.avatar,
                                            ),
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    call.caller?.name ??
                                                        context.tr.unknownName,
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  Text(
                                                    context.tr.callerLabel,
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color:
                                                          AppColors.textMuted,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8.w,
                                              ),
                                              child: Icon(
                                                isVideo
                                                    ? Icons.videocam
                                                    : Icons.call,
                                                size: 20.sp,
                                                color: isMissed
                                                    ? AppColors.errorColor
                                                    : AppColors.primaryColor,
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    call.receiver?.name ??
                                                        context.tr.unknownName,
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.end,
                                                  ),
                                                  Text(
                                                    context.tr.receiverLabel,
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color:
                                                          AppColors.textMuted,
                                                    ),
                                                    textAlign: TextAlign.end,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            _buildUserAvatar(
                                              call.receiver?.name ??
                                                  context.tr.receiverLabel,
                                              call.receiver?.avatar,
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 12.h),
                                        Container(
                                          height: 1,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                AppColors.cardBorder.withValues(
                                                  alpha: 0,
                                                ),
                                                AppColors.cardBorder,
                                                AppColors.cardBorder.withValues(
                                                  alpha: 0,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 12.h),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  isMissed
                                                      ? Icons.call_missed
                                                      : Icons.call_made,
                                                  color: isMissed
                                                      ? AppColors.errorColor
                                                      : AppColors.accept,
                                                  size: 16.sp,
                                                ),
                                                SizedBox(width: 4.w),
                                                Text(
                                                  _statusLabel(
                                                    context,
                                                    call.status,
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: 11.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: isMissed
                                                        ? AppColors.errorColor
                                                        : AppColors.accept,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "$dateStr  |  $timeStr",
                                              style: TextStyle(
                                                fontSize: 11.sp,
                                                color: AppColors.textSecondary,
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
                        },
                        orElse: () =>
                            const SliverToBoxAdapter(child: SizedBox.shrink()),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     showModalBottomSheet(
      //       context: context,
      //       isScrollControlled: true,
      //       backgroundColor: Colors.transparent,
      //       builder: (context) => const DialPad(),
      //     );
      //   },
      //   backgroundColor: AppColors.primaryColor,
      //   child: const Icon(Icons.dialpad, color: Colors.white),
      // ),
    );
  }

  String _statusLabel(BuildContext context, String status) {
    switch (status.toLowerCase()) {
      case 'missed':
        return context.tr.callNotAnswered;
      case 'completed':
        return context.tr.callStatusCompleted;
      case 'accepted':
        return context.tr.callStatusAccepted;
      case 'pending':
        return context.tr.callStatusPending;
      case 'ended':
        return context.tr.callStatusEnded;
      case 'cancelled':
      case 'rejected':
        return context.tr.callStatusCancelled;
      default:
        return status.toUpperCase();
    }
  }

  Widget _buildUserAvatar(String name, String? avatar) {
    return Container(
      width: 42.r,
      height: 42.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.accentGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.25),
            blurRadius: 8,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(2.r),
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.cardElevated,
          ),
          child: ClipOval(
            child: avatar != null && avatar.isNotEmpty
                ? CachedNetworkImageWrapper(
                    imageUrl: avatar.startsWith('http')
                        ? avatar
                        : "https://snapcall.coddiv.com/$avatar",
                    fit: BoxFit.cover,
                    useAvatarPlaceholder: true,
                  )
                : const ColoredBox(
                    color: AppColors.cardElevated,
                    child: Center(
                      child: Icon(
                        Icons.person,
                        color: AppColors.textMuted,
                        size: 22,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
