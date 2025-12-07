import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/home/ui/widgets/video_call_and_voice_call.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/features/home/ui/widgets/quick_contact_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';
import 'package:snapcalls_app/features/home/ui/widgets/home_search_bar.dart';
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
      body: SafeArea(
        child: CustomScrollView(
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

                    // Quick Actions / categories
                    const QuickContactList(),
                    SizedBox(height: 20.h),
                    const ScheduledCallsList(),
                    SizedBox(height: 20.h),
                    const FastCallSection(),
                    SizedBox(height: 80.h), // Bottom padding for nav bar
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
