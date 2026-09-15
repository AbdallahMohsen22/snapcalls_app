import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/ui/widgets/scheduled_call_card.dart';

class ScheduledCallsList extends StatelessWidget {
  const ScheduledCallsList({super.key});

  static final ScheduledCallModel _skeletonCall = ScheduledCallModel(
    id: 0,
    callerId: 0,
    receiverId: -1,
    callDateTime: DateTime.now(),
    durationMinutes: 30,
    type: 'video',
    reason: 'موعد تجريبي',
    status: 'completed',
    caller: const auth.UserModel(
      id: 0,
      name: 'اسم المستخدم',
      email: '',
      phone: '',
      isVerified: false,
    ),
    receiver: const auth.UserModel(
      id: -1,
      name: 'اسم المستخدم',
      email: '',
      phone: '',
      isVerified: false,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScheduledCubit, ScheduledState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Text(
                    context.tr.scheduledCalls,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(8.r),
                  onTap: () => context.pushNamed(allScheduledCallsPageRoute),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Text(
                      context.tr.viewAll,
                      style: CustomTextStyle.k400RegularF14,
                    ),
                  ),
                ),
              ],
            ),
            state.maybeWhen(
              loading: () => Skeletonizer(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    2,
                    (index) => Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: ScheduledCallCard(
                        call: _skeletonCall,
                        currentUserId: null,
                        onTap: () {},
                      ),
                    ),
                  ),
                ),
              ),
              loaded: (calls, hasReachedMax, currentPage) {
                if (calls.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Text(
                        context.tr.noScheduledCallsYet,
                        style: CustomTextStyle.k400RegularF14,
                      ),
                    ),
                  );
                }

                final currentUserId =
                    di<AuthRepository>().userNotifier.value?.id;

                return Column(
                  children: [
                    ...calls.map(
                      (call) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: ScheduledCallCard(
                          call: call,
                          currentUserId: currentUserId,
                          onTap: () {
                            context.pushNamed(
                              scheduledCallDetailsPageRoute,
                              arguments: {'callId': call.id},
                            );
                          },
                        ),
                      ),
                    ),
                    if (!hasReachedMax)
                      TextButton(
                        onPressed: () {
                          context.read<ScheduledCubit>().getScheduledCalls();
                        },
                        child: Text(
                          context.tr.viewAll,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                  ],
                );
              },
              error: (message) => Center(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}
