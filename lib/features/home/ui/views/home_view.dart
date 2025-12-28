import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/home/ui/widgets/video_call_and_voice_call.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/features/home/ui/widgets/categories_contact_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/home_search_bar.dart';
import 'package:snapcalls_app/features/home/ui/widgets/fast_call_section.dart';
import 'package:snapcalls_app/features/home/ui/widgets/contacts_section.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di<ScheduledCubit>()..getScheduledCalls(),
        ),
      ],
      child: BlocListener<CallsCubit, calls_state.CallsState>(
        listener: (context, state) {
          state.maybeWhen(
            startCallSuccess: (callSession) {
              context.pushNamed(
                videoCallPageRoute,
                arguments: {
                  'callSession': callSession,
                  'isVideoCall': callSession.type == 'video',
                },
              );
            },
            startCallError: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            orElse: () {},
          );
        },
        child: Scaffold(
          body: SafeArea(
            child: Builder(
              builder: (context) {
                return RefreshIndicator(
                  onRefresh: () async {
                    await Future.wait([
                      context.read<ScheduledCubit>().getScheduledCalls(
                        isRefresh: true,
                      ),
                      context
                          .read<ContactCategoriesCubit>()
                          .getContactCategories(isRefresh: true),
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
                              SizedBox(height: 20.h),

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
                                height: 80.h,
                              ), // Bottom padding for nav bar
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
        ),
      ),
    );
  }
}
