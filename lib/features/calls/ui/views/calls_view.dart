import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/calls/widgets/dial_pad.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';

class CallsView extends StatelessWidget {
  const CallsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<CallsCubit>()..getCallHistory(),
      child: Scaffold(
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
                                Text(
                                  context.tr.viewAll,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12.sp,
                                  ),
                                ),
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
                            child: Center(child: Text(message)),
                          ),
                          loaded: (calls) {
                            if (calls.isEmpty) {
                              return const SliverFillRemaining(
                                child: Center(
                                  child: Text("لا توجد مكالمات بعد"),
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

                                  return Container(
                                    padding: EdgeInsets.all(12.r),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16.r),
                                      border: Border.all(
                                        color: Colors.blue.withOpacity(0.3),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(8.r),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12.r,
                                            ),
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                          child: Icon(
                                            isVideo
                                                ? Icons.videocam_outlined
                                                : Icons.call_outlined,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        const Spacer(),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              call.receiver?.name ??
                                                  call.caller?.name ??
                                                  "مستخدم",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.sp,
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "${call.status} ${call.session?.startTime?.toLocal().toString().substring(11, 16) ?? ''}",
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: 12.sp,
                                                  ),
                                                ),
                                                SizedBox(width: 4.w),
                                                Icon(
                                                  isMissed
                                                      ? Icons.call_missed
                                                      : Icons.call_made,
                                                  color: isMissed
                                                      ? Colors.red
                                                      : Colors.green,
                                                  size: 14.sp,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(width: 12.w),
                                        GestureDetector(
                                          onTap: () {
                                            context.pushNamed(
                                              userProfilePageRoute,
                                              arguments: {
                                                'userId':
                                                    call.receiverId ??
                                                    call.callerId,
                                                'callId': call.id,
                                              },
                                            );
                                          },
                                          child: CircleAvatar(
                                            backgroundImage: NetworkImage(
                                              call.receiver?.avatar ??
                                                  call.caller?.avatar ??
                                                  "https://i.pravatar.cc/150?u=${call.id}",
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          orElse: () => const SliverToBoxAdapter(
                            child: SizedBox.shrink(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => const DialPad(),
            );
          },
          backgroundColor: AppColors.primaryColor,
          child: const Icon(Icons.dialpad, color: Colors.white),
        ),
      ),
    );
  }
}
