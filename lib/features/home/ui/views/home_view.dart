import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';

import 'package:snapcalls_app/features/home/ui/widgets/home_search_bar.dart';
import 'package:snapcalls_app/features/home/ui/widgets/categories_contact_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/contacts_section.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/fast_call_section.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  /// Category selected in the segmented bar; null = all contacts.
  int? _categoryId;

  static String _avatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return '';
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  /// "+ Schedule call": pick a person first, then open the schedule screen.
  Future<void> _scheduleNewCall() async {
    final user = await showModalBottomSheet<AllUsersModel>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<UsersCubit>(),
        child: const _ChooseUserSheet(),
      ),
    );
    if (user == null || !mounted) return;
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: user.id,
      receiverName: user.name,
      receiverAvatarUrl: _avatarUrl(user.avatar),
    );
    if (scheduled && mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Builder(
          builder: (context) {
            return RefreshIndicator(
              color: AppColors.accentCyan,
              backgroundColor: AppColors.cardElevated,
              onRefresh: () async {
                await Future.wait([
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  ),
                  context.read<ContactCategoriesCubit>().getContactCategories(
                    isRefresh: true,
                  ),
                  context.read<UsersCubit>().getAllUsers(isRefresh: true),
                  context.read<ContactsCubit>().getAllContacts(isRefresh: true),
                ]);
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: const _HomeBrand(),
                    ),
                  ),
                  const CustomSliverAppBar(),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const HomeSearchBar(),
                          SizedBox(height: 16.h),

                          CategoriesContactList(
                            onCategoryChanged: (id) =>
                                setState(() => _categoryId = id),
                          ),
                          SizedBox(height: 22.h),

                          ContactsSection(categoryId: _categoryId),
                          SizedBox(height: 22.h),

                          _ScheduledPanel(onScheduleNew: _scheduleNewCall),
                          SizedBox(height: 22.h),

                          const FastCallSection(),
                          SizedBox(
                            height: 110.h,
                          ), // Bottom padding for the floating nav bar
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Large "Snap Calls" wordmark with the gradient waveform mark.
class _HomeBrand extends StatelessWidget {
  const _HomeBrand();

  static const _bars = [0.45, 0.75, 1.0, 0.7, 0.45];

  /// The brand gradient uses directional alignments, so turning it into a
  /// shader needs an explicit direction (shader callbacks get no context).
  /// The mark always runs cyan → purple left-to-right, in every locale.
  static Shader _brandShader(Rect bounds) => AppColors.accentGradient
      .createShader(bounds, textDirection: TextDirection.ltr);

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontFamily: UiConstants.mainFontFamily,
      color: AppColors.textPrimary,
      fontSize: 26.sp,
      fontWeight: FontWeight.w700,
      height: 1.2,
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      // Scales the whole wordmark down instead of overflowing on narrow
      // screens or with large system font sizes.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Directionality(
          // Brand mark reads the same in every locale.
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: _brandShader,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final f in _bars)
                      Container(
                        width: 5.r,
                        height: 34.r * f,
                        margin: EdgeInsets.symmetric(horizontal: 2.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(width: 10.r),
              Text('Snap ', style: textStyle),
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: _brandShader,
                child: Text('Calls', style: textStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Highlighted panel wrapping the scheduled calls list plus a gradient
/// "+ Schedule call" button.
class _ScheduledPanel extends StatelessWidget {
  const _ScheduledPanel({required this.onScheduleNew});

  final VoidCallback onScheduleNew;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 16.h, 12.w, 14.h),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.accentCyan.withValues(alpha: 0.45),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentCyan.withValues(alpha: 0.12),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ScheduledCallsList(),
          SizedBox(height: 4.h),
          GradientButton(
            label: context.tr.scheduleCall,
            icon: Icons.add_rounded,
            height: 54,
            onPressed: onScheduleNew,
          ),
        ],
      ),
    );
  }
}

/// Bottom sheet listing users to schedule a call with; pops the chosen user.
class _ChooseUserSheet extends StatelessWidget {
  const _ChooseUserSheet();

  @override
  Widget build(BuildContext context) {
    final currentUserId = di<AuthRepository>().userNotifier.value?.id;
    return SafeArea(
      top: false,
      minimum: EdgeInsets.all(10.r),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.cardElevated, AppColors.surface],
          ),
          borderRadius: BorderRadius.circular(28.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.borderStrong,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              context.tr.homeChooseContact,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),
            Flexible(
              child: BlocBuilder<UsersCubit, UsersState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (users) {
                      final others = users
                          .where((u) => u.id != currentUserId)
                          .where(
                            (u) => !context
                                .watch<BlockedUsersCubit>()
                                .state
                                .isBlocked(u.id),
                          )
                          .toList();
                      if (others.isEmpty) {
                        return Padding(
                          padding: EdgeInsets.all(20.r),
                          child: Text(
                            context.tr.noUsersFound,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.textMuted),
                          ),
                        );
                      }
                      return ListView.separated(
                        shrinkWrap: true,
                        itemCount: others.length,
                        separatorBuilder: (_, __) => SizedBox(height: 8.h),
                        itemBuilder: (context, i) {
                          final user = others[i];
                          final avatar = _HomeViewState._avatarUrl(user.avatar);
                          return GlassCard(
                            radius: 16,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            onTap: () => Navigator.pop(context, user),
                            child: Row(
                              children: [
                                ClipOval(
                                  child: avatar.isNotEmpty
                                      ? CachedNetworkImageWrapper(
                                          imageUrl: avatar,
                                          width: 40.r,
                                          height: 40.r,
                                          fit: BoxFit.cover,
                                          useAvatarPlaceholder: true,
                                        )
                                      : Container(
                                          width: 40.r,
                                          height: 40.r,
                                          color: AppColors.cardElevated,
                                          child: const Icon(
                                            Icons.person_rounded,
                                            color: AppColors.textMuted,
                                          ),
                                        ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Text(
                                    user.name ?? context.tr.guestLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_month_rounded,
                                  color: AppColors.accentCyan,
                                  size: 20.sp,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    orElse: () => Padding(
                      padding: EdgeInsets.all(24.r),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.accentCyan,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
