import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';

import 'package:snapcalls_app/features/home/ui/widgets/home_search_bar.dart';
import 'package:snapcalls_app/features/home/ui/widgets/video_call_and_voice_call.dart';
import 'package:snapcalls_app/features/home/ui/widgets/categories_contact_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/contacts_section.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/fast_call_section.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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
                  context.read<ContactsCubit>().getAllContacts(
                    isRefresh: true,
                  ),
                ]);
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  const CustomSliverAppBar(),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8.h),

                          const HomeSearchBar(),
                          SizedBox(height: 20.h),

                          const VideoCallAndVoiceCall(),
                          SizedBox(height: 20.h),

                          // Categories
                          const CategoriesContactList(),
                          SizedBox(height: 12.h),

                          const ContactsSection(),
                          SizedBox(height: 20.h),

                          const ScheduledCallsList(),
                          SizedBox(height: 20.h),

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
