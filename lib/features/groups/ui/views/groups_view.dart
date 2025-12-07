import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';

class GroupsView extends StatelessWidget {
  const GroupsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverFillRemaining(
              child: Center(
                child: Text(
                  "المجموعات - قريبا",
                  style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
