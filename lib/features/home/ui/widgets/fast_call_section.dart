import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/home/ui/widgets/user_call_list_item.dart';

class FastCallSection extends StatefulWidget {
  const FastCallSection({super.key});

  @override
  State<FastCallSection> createState() => _FastCallSectionState();
}

class _FastCallSectionState extends State<FastCallSection> {
  int? _currentUserId;

  @override
  void initState() {
    super.initState();
    _fetchCurrentUser();
    context.read<UsersCubit>().getAllUsers();
  }

  Future<void> _fetchCurrentUser() async {
    final authRepo = di<AuthRepository>();
    final user = await authRepo.getUserData();
    if (mounted) {
      setState(() {
        _currentUserId = user?.id;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.allUsers,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              InkWell(
                borderRadius: BorderRadius.circular(8.r),
                onTap: () => context.pushNamed(allUsersPageRoute),
                child: Text(
                  context.tr.viewAll,
                  style: CustomTextStyle.k400RegularF14,
                ),
              ),
            ],
          ),
        ),
        BlocBuilder<UsersCubit, UsersState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                itemBuilder: (context, index) =>
                    const UserCallListItemSkeleton(),
              ),
              loaded: (users) {
                final filteredUsers = users
                    .where((user) => user.id != _currentUserId)
                    .toList();

                if (filteredUsers.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Text(
                        context.tr.noUsersFound,
                        style: CustomTextStyle.k400RegularF14,
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredUsers.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) {
                    return UserCallListItem(user: filteredUsers[index]);
                  },
                );
              },
              error: (message) => Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Text(
                    message,
                    style: TextStyle(color: Colors.red, fontSize: 12.sp),
                  ),
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ],
    );
  }
}
