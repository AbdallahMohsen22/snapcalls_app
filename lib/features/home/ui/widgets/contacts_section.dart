import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart'
    as contacts_state;
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/generated/assets.dart';

class ContactsSection extends StatefulWidget {
  const ContactsSection({super.key});

  @override
  State<ContactsSection> createState() => _ContactsSectionState();
}

class _ContactsSectionState extends State<ContactsSection> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ContactsCubit>().getAllContacts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  /// Triggers the next page once the user scrolls near the trailing edge,
  /// rather than waiting for them to hit the exact end.
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 120.w) {
      context.read<ContactsCubit>().loadMoreContacts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactsCubit, contacts_state.ContactsState>(
      buildWhen: (previous, current) => current.maybeMap(
        loading: (_) => true,
        loaded: (_) => true,
        error: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => SizedBox(
            height: 90.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: 5,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) => _buildSkeletonItem(),
            ),
          ),
          loaded: (contacts, hasMore, isLoadingMore) {
            if (contacts.isEmpty) return const SizedBox.shrink();
            final itemCount = contacts.length + (isLoadingMore ? 1 : 0);
            return Container(
              height: 95.h,
              alignment: Alignment.centerRight,
              child: ListView.separated(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                itemCount: itemCount,
                separatorBuilder: (context, index) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  if (index >= contacts.length) {
                    return _buildLoadMoreIndicator();
                  }
                  final contact = contacts[index];
                  return _buildContactItem(context, contact);
                },
              ),
            );
          },
          error: (message) => Center(
            child: Text(
              message,
              style: TextStyle(color: AppColors.errorColor, fontSize: 12.sp),
            ),
          ),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildLoadMoreIndicator() {
    return SizedBox(
      width: 60.r,
      child: Center(
        child: SizedBox(
          width: 22.r,
          height: 22.r,
          child: const CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(BuildContext context, ContactModel contact) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(contactDetailsPageRoute, arguments: contact);
      },
      onLongPressStart: (details) {
        _showContactMenu(context, contact, details.globalPosition);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: 60.r,
                height: 60.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cardElevated,
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30.r),
                  child: (contact.avatar != null && contact.avatar!.isNotEmpty)
                      ? CachedNetworkImageWrapper(
                          imageUrl: contact.avatar!.startsWith('http')
                              ? contact.avatar!
                              : "https://snapcall.coddiv.com/${contact.avatar}",
                          height: 60.r,
                          width: 60.r,
                          fit: BoxFit.cover,
                        )
                      : Icon(Icons.person, size: 30.sp, color: AppColors.textMuted),
                ),
              ),
              /*Positioned(
                top: 2.r,
                right: 2.r,
                child: Container(
                  width: 12.r,
                  height: 12.r,
                  decoration: BoxDecoration(
                    color: AppColors.accept,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.r),
                  ),
                ),
              ),*/
            ],
          ),
          SizedBox(height: 6.h),
          SizedBox(
            width: 60.r,
            child: Text(
              contact.name.split(' ').first,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showContactMenu(
    BuildContext context,
    ContactModel contact,
    Offset position,
  ) {
    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        position.dx,
        position.dy,
      ),
      items: [
        PopupMenuItem<String>(
          value: 'video',
          child: Row(
            children: [
              const Icon(Icons.videocam_outlined),
              SizedBox(width: 8.w),
              Text(context.tr.instantVideoCall),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'audio',
          child: Row(
            children: [
              const Icon(Icons.call_outlined),
              SizedBox(width: 8.w),
              Text(context.tr.instantAudioCall),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'schedule',
          child: Row(
            children: [
              SvgPicture.asset(Assets.svgsInactiveScheduled, height: 20.h),
              SizedBox(width: 8.w),
              Text(context.tr.scheduleCall),
            ],
          ),
        ),
      ],
    ).then((value) async {
      if (value == null) return;
      if (value == 'schedule') {
        final result = await showDialog(
          context: context,
          builder: (dialogContext) => BlocProvider(
            create: (context) => di<ScheduledCubit>(),
            child: ScheduleCallDialog(receiverId: contact.userId),
          ),
        );
        if (result == true && context.mounted) {
          context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
        }
      } else {
        final options = await CallStartOptionsDialog.show(
          context,
          receiverName: contact.name,
          initialType: value == 'video' ? 'video' : 'audio',
        );
        if (options == null || !context.mounted) return;
        context.read<CallsCubit>().startCallSession(
          receiverId: contact.userId,
          receiverName: contact.name,
          receiverAvatar: contact.avatar,
          type: options.type,
          duration: options.duration,
        );
      }
    });
  }

  Widget _buildSkeletonItem() {
    return Column(
      children: [
        Container(
          width: 60.r,
          height: 60.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.cardElevated,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: 40.w,
          height: 10.h,
          decoration: BoxDecoration(
            color: AppColors.cardElevated,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    );
  }
}
