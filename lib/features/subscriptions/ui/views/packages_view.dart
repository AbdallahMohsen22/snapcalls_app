import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_cubit.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_state.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';
import 'package:snapcalls_app/generated/l10n.dart';

class PackagesView extends StatefulWidget {
  const PackagesView({super.key});

  @override
  State<PackagesView> createState() => _PackagesViewState();
}

class _PackagesViewState extends State<PackagesView> {
  /// Notifications
  // @GET("notifications") // These lines are commented out to maintain syntactic correctness.
  // Future<NotificationsResponseModel> getAllNotifications(
  //   @Query("page") int page,
  // );

  // @GET("notifications/unread-count")
  // Future<UnreadCountResponseModel> getUnreadNotificationCount();

  // @POST("notifications/{id}/read")
  // Future<void> markNotificationAsRead(@Path("id") int id);

  // @POST("notifications/all/read")
  // Future<void> markAllNotificationsAsRead();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.packages,style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.arrow_back_ios_new,
            size: 18.sp,
            color: Colors.black,
          ),
        ),
      ),
      body: BlocProvider(
        create: (context) => di<SubscriptionsCubit>()..getAllPlans(),
        child: BlocConsumer<SubscriptionsCubit, SubscriptionsState>(
          listener: (context, state) {
            state.maybeWhen(
              subscribeSuccess: (subscription) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.tr.subscribeSuccess),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.pop(context);
              },
              subscribeError: (message) {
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
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (plans) => _buildPlansList(context, plans),
              error: (message) => Center(child: Text(message)),
              orElse: () => const Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPlansList(BuildContext context, List<PlanModel> plans) {
    if (plans.isEmpty) {
      return Center(
        child: Text(
          context.tr.noPlansAvailable,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];
        return _buildPlanCard(context, plan);
      },
    );
  }

  Widget _buildPlanCard(BuildContext context, PlanModel plan) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header with Gradient
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: Column(
              children: [
                Text(
                  plan.name,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${plan.price} ',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: context.tr.iqd,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                // Info Grid
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoItem(
                      icon: Icons.calendar_today,
                      value: '${plan.durationDays} ${context.tr.days}',
                      label: context.tr.duration,
                    ),
                    if (plan.callBalance != null)
                      _buildInfoItem(
                        icon: Icons.call,
                        value: '${plan.callBalance}',
                        label: context.tr.callBalance,
                      ),
                  ],
                ),

                if (plan.groupCallBalance != null) ...[
                  SizedBox(height: 16.h),
                  _buildInfoItem(
                    icon: Icons.groups,
                    value: '${plan.groupCallBalance}',
                    label: context.tr.groupCallBalance,
                  ),
                ],

                SizedBox(height: 16.h),
                const Divider(),
                SizedBox(height: 16.h),

                // Features List
                if (plan.features != null && plan.features!.isNotEmpty) ...[
                  ...plan.features!.map(
                    (feature) => _buildFeatureItem(feature),
                  ),
                  SizedBox(height: 20.h),
                ],

                // Subscribe Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          title: Text(context.tr.confirmSubscription),
                          content: Text(
                            context.tr.confirmSubscriptionMessage(plan.name),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: Text(context.tr.common_cancel),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                context.read<SubscriptionsCubit>().subscribe(
                                  planId: plan.id,
                                  paymentMethod: 'PayPal',
                                );
                              },
                              child: Text(context.tr.common_confirm),
                            ),
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      context.tr.subscribeNow,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 24.r),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 20.r),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              feature,
              style: TextStyle(fontSize: 14.sp, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
