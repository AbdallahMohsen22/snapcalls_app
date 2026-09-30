import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => Size(double.infinity.w, 60.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: BlocBuilder<LocationCubit, LocationState>(
                  builder: (context, state) {
                    if (state is LocationLoading) {
                      return const Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 28),
                          Text(
                            'Loading...',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      );
                    } else if (state is LocationLoaded) {
                      return Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 28),
                          Text(
                            state.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      );
                    } else if (state is LocationError) {
                      return const Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 28),
                          Text(
                            'Error',
                            style: TextStyle(
                              color: AppColors.errorColor,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      );
                    }
                    return const Row(
                      children: [
                        Icon(Icons.location_on_outlined, size: 28),
                        Text(
                          'Unknown',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                onPressed: () => context.read<LocationCubit>().getLocation(),
                color: AppColors.accentCyan,
              ),
              wGap10,
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),
          const Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                Icon(
                  Icons.notifications_none,
                  color: AppColors.accentCyan,
                  size: 28,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
