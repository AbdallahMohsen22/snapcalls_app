import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_cubit.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_state.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';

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
          color: AppColors.textPrimary,
        ),),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.arrow_back_ios_new,
            size: 18.sp,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocProvider(
        create: (context) => di<SubscriptionsCubit>()..getAllPlans(),
        child: BlocConsumer<SubscriptionsCubit, SubscriptionsState>(
          listener: (context, state) {
            state.maybeWhen(
              subscribeSuccess: (subscription) {
                context.showSuccessSnackBar(context.tr.subscribeSuccess);
                Navigator.pop(context);
              },
              subscribeError: (message) {
                context.showErrorSnackBar(message);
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
            color: AppColors.textMuted,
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
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E283E),
            Color(0xFF101726),
          ],
        ),
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: AppColors.cardBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.08),
            blurRadius: 24,
            spreadRadius: -4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header with plan name, badge, and price
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primaryColor.withValues(alpha: 0.2),
                    AppColors.accentCyan.withValues(alpha: 0.06),
                  ],
                ),
                border: const Border(
                  bottom: BorderSide(
                    color: AppColors.cardBorder,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          plan.name,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: AppColors.primaryColor.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.workspace_premium_rounded,
                              size: 14.sp,
                              color: AppColors.primaryColor,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '${plan.durationDays} ${context.tr.days}',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        plan.price,
                        style: TextStyle(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        context.tr.iqd,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accentCyan,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '/ ${plan.durationDays} ${context.tr.days}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Card Body: Metrics, features and action
            Padding(
              padding: EdgeInsets.all(18.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Info mini-cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildMetricTile(
                          icon: Icons.calendar_month_rounded,
                          iconColor: AppColors.accentCyan,
                          value: '${plan.durationDays} ${context.tr.days}',
                          label: context.tr.duration,
                        ),
                      ),
                      if (plan.callBalance != null) ...[
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _buildMetricTile(
                            icon: Icons.phone_in_talk_rounded,
                            iconColor: AppColors.primaryColor,
                            value: '${plan.callBalance}',
                            label: context.tr.callBalance,
                          ),
                        ),
                      ],
                      if (plan.groupCallBalance != null) ...[
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _buildMetricTile(
                            icon: Icons.groups_rounded,
                            iconColor: AppColors.accept,
                            value: '${plan.groupCallBalance}',
                            label: context.tr.groupCallBalance,
                          ),
                        ),
                      ],
                    ],
                  ),

                  // Features List
                  if (plan.features != null && plan.features!.isNotEmpty) ...[
                    SizedBox(height: 18.h),
                    Container(
                      height: 1,
                      color: AppColors.cardBorder,
                    ),
                    SizedBox(height: 16.h),
                    ...plan.features!.map(
                      _buildFeatureItem,
                    ),
                  ],

                  SizedBox(height: 20.h),

                  // Subscribe Button with gradient
                  Container(
                    width: double.infinity,
                    height: 48.h,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primaryColor,
                          Color(0xFF7C3AED),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryColor.withValues(alpha: 0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(14.r),
                      child: InkWell(
                        onTap: () => _showSubscriptionConfirmation(context, plan),
                        borderRadius: BorderRadius.circular(14.r),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                context.tr.subscribeNow,
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Icon(
                                isRtl
                                    ? Icons.arrow_back_rounded
                                    : Icons.arrow_forward_rounded,
                                size: 18.sp,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSubscriptionConfirmation(BuildContext context, PlanModel plan) {
    showDialog(
      context: context,
      builder: (dialogContext) => AppDialog(
        icon: Container(
          width: 44.r,
          height: 44.r,
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primaryColor.withValues(alpha: 0.4),
            ),
          ),
          child: Icon(
            Icons.workspace_premium_rounded,
            color: AppColors.primaryColor,
            size: 24.sp,
          ),
        ),
        title: context.tr.confirmSubscription,
        subtitle: plan.name,
        actions: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(dialogContext),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.cardBorder),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  context.tr.common_cancel,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  context.read<SubscriptionsCubit>().subscribe(
                    planId: plan.id,
                    paymentMethod: 'PayPal',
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
                  context.tr.common_confirm,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.confirmSubscriptionMessage(plan.name),
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: AppColors.cardElevated,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.duration,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    '${plan.durationDays} ${context.tr.days}',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.cardElevated.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.cardBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: iconColor, size: 16.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Container(
            width: 20.r,
            height: 20.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accept.withValues(alpha: 0.15),
              border: Border.all(
                color: AppColors.accept.withValues(alpha: 0.35),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.check_rounded,
                color: AppColors.accept,
                size: 13.sp,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              feature,
              style: TextStyle(
                fontSize: 13.5.sp,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
