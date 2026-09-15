import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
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
      backgroundColor: AppColors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.primaryWhite,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.black,
            size: 18.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.allUsers,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
            child: TextField(
              controller: _searchController,
              textAlign: TextAlign.right,
              onChanged: (query) =>
                  context.read<UsersCubit>().searchUsers(query),
              style: CustomTextStyle.k400RegularF14,
              decoration: InputDecoration(
                hintText: context.tr.searchUsersHint,
                hintStyle: CustomTextStyle.kFormFieldTextStyle,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: AppColors.grey.shade400,
                ),
                filled: true,
                fillColor: AppColors.primaryWhite,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide(color: AppColors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide(color: AppColors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: const BorderSide(color: AppColors.primaryColor),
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
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 12.h),
                    itemBuilder: (context, index) =>
                        const UserCallListItemSkeleton(),
                  ),
                  loaded: (users) {
                    final filteredUsers = users
                        .where((user) => user.id != _currentUserId)
                        .toList();

                    if (filteredUsers.isEmpty) {
                      return Center(
                        child: Text(
                          context.tr.noSearchResults,
                          style: CustomTextStyle.k400RegularF14,
                        ),
                      );
                    }

                    return RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: () =>
                          context.read<UsersCubit>().getAllUsers(),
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
                  error: (message) => Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.errorColor,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
