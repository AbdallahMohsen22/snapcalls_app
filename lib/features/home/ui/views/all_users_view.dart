import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/home/ui/widgets/user_call_list_item.dart';

class AllUsersView extends StatefulWidget {
  const AllUsersView({super.key});

  @override
  State<AllUsersView> createState() => _AllUsersViewState();
}

class _AllUsersViewState extends State<AllUsersView> {
  final TextEditingController _searchController = TextEditingController();
  int? _currentUserId;

  @override
  void initState() {
    super.initState();
    _currentUserId = di<AuthRepository>().userNotifier.value?.id;

    final state = context.read<UsersCubit>().state;
    final hasData = state.mapOrNull(loaded: (_) => true) ?? false;
    if (!hasData) {
      context.read<UsersCubit>().getAllUsers();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 64.h,
        leadingWidth: 64.w,
        leading: Center(
          child: GlassIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onTap: () => Navigator.pop(context),
          ),
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.graphic_eq_rounded,
                  color: AppColors.accentCyan,
                  size: 18.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  context.tr.allUsers,
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            BlocBuilder<UsersCubit, UsersState>(
              builder: (context, state) {
                final count = state.maybeWhen(
                  loaded: (users) =>
                      users.where((u) => u.id != _currentUserId).length,
                  orElse: () => null,
                );
                if (count == null) return const SizedBox.shrink();
                return Padding(
                  padding: EdgeInsets.only(top: 2.h),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.accentCyan.withValues(alpha: 0),
                  AppColors.accentCyan.withValues(alpha: 0.4),
                  AppColors.accentPurple.withValues(alpha: 0.4),
                  AppColors.accentPurple.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      ),
      body: GlowBackground(
        child: SafeArea(bottom: false, child: _buildBody(context)),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
          child: TextField(
            controller: _searchController,
            textAlign: TextAlign.start,
            onChanged: (query) => context.read<UsersCubit>().searchUsers(query),
            style: CustomTextStyle.k400RegularF14,
            decoration: InputDecoration(
              hintText: context.tr.searchUsersHint,
              hintStyle: CustomTextStyle.kFormFieldTextStyle,
              prefixIcon: Icon(
                Icons.search_rounded,
                color: AppColors.textMuted,
              ),
              filled: true,
              fillColor: AppColors.card,
              contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide(color: AppColors.cardBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide(color: AppColors.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.accentCyan),
              ),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<UsersCubit, UsersState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => ListView.separated(
                  padding: EdgeInsets.all(16.r),
                  itemCount: 6,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) =>
                      const UserCallListItemSkeleton(),
                ),
                loaded: (users) {
                  final filteredUsers = users
                      .where((user) => user.id != _currentUserId)
                      .where(
                        (user) => !context
                            .watch<BlockedUsersCubit>()
                            .state
                            .isBlocked(user.id),
                      )
                      .toList();

                  if (filteredUsers.isEmpty) {
                    final searching = _searchController.text.trim().isNotEmpty;
                    return RefreshIndicator(
                      color: AppColors.accentCyan,
                      backgroundColor: AppColors.cardElevated,
                      onRefresh: () => context
                          .read<UsersCubit>()
                          .getAllUsers(isRefresh: true),
                      child: EmptyStateView(
                        fill: true,
                        icon: searching
                            ? Icons.person_search_rounded
                            : Icons.groups_2_rounded,
                        title: searching
                            ? context.tr.noSearchResults
                            : context.tr.emptyUsersTitle,
                        message: searching
                            ? context.tr.emptySearchMessage
                            : context.tr.emptyUsersMessage,
                        secondaryLabel: searching
                            ? context.tr.clearSearch
                            : null,
                        onSecondary: searching
                            ? () {
                                _searchController.clear();
                                context.read<UsersCubit>().searchUsers('');
                              }
                            : null,
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColors.accentCyan,
                    backgroundColor: AppColors.cardElevated,
                    onRefresh: () => context.read<UsersCubit>().getAllUsers(),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(16.r),
                      itemCount: filteredUsers.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        return UserCallListItem(user: filteredUsers[index]);
                      },
                    ),
                  );
                },
                error: (message) => EmptyStateView.error(
                  fill: true,
                  title: context.tr.somethingWentWrong,
                  message: message,
                  actionLabel: context.tr.tryAgain,
                  onAction: () =>
                      context.read<UsersCubit>().getAllUsers(isRefresh: true),
                ),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ),
      ],
    );
  }
}
