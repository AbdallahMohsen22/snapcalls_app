import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/core/shared/widgets/cached_network_image_wrapper.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart' as contacts_state;
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart' as calls_state;
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';

class ContactsSection extends StatefulWidget {
  const ContactsSection({super.key});

  @override
  State<ContactsSection> createState() => _ContactsSectionState();
}

class _ContactsSectionState extends State<ContactsSection> {
  @override
  void initState() {
    super.initState();
    context.read<ContactsCubit>().getAllContacts();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CallsCubit, calls_state.CallsState>(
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
      child: BlocBuilder<ContactsCubit, contacts_state.ContactsState>(
        buildWhen: (previous, current) => current is contacts_state.Loading || current is contacts_state.Loaded || current is contacts_state.Error,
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
            loaded: (contacts) {
              return Container(
                height: 95.h,
                alignment: Alignment.centerRight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  itemCount: contacts.length,
                  separatorBuilder: (context, index) => SizedBox(width: 12.w),
                  itemBuilder: (context, index) {
                    // if (index == 0) {
                    //   return _buildAllItem();
                    // }
                    final contact = contacts[index];
                    return _buildContactItem(context, contact);
                  },
                ),
              );
            },
            error: (message) => Center(
              child: Text(
                message,
                style: TextStyle(color: Colors.red, fontSize: 12.sp),
              ),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildAllItem() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              width: 60.r,
              height: 60.r,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00E676),
              ),
            ),
            Positioned(
              top: 2.r,
              right: 2.r,
              child: Container(
                width: 12.r,
                height: 12.r,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.r),
                ),
              ),
            ),
          ],
        ),
        // SizedBox(height: 6.h),
        // Text(
        //   "الكل",
        //   style: TextStyle(
        //     fontSize: 12.sp,
        //     fontWeight: FontWeight.w500,
        //     color: Colors.black,
        //   ),
        //   textAlign: TextAlign.center,
        // ),
      ],
    );
  }

  Widget _buildContactItem(BuildContext context, ContactModel contact) {
    return GestureDetector(
      onTapDown: (details) {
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
                  color: Colors.grey.shade100,
                  border: Border.all(color: Colors.grey.shade200),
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
                      : Icon(Icons.person, size: 30.sp, color: Colors.grey),
                ),
              ),
              Positioned(
                top: 2.r,
                right: 2.r,
                child: Container(
                  width: 12.r,
                  height: 12.r,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.r),
                  ),
                ),
              ),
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
                color: Colors.black,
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

  void _showContactMenu(BuildContext context, ContactModel contact, Offset position) {
    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(position.dx, position.dy, position.dx, position.dy),
      items: [
        PopupMenuItem<String>(
          value: 'video',
          child: Row(
            children: [
              const Icon(Icons.videocam_outlined),
              SizedBox(width: 8.w),
              const Text('اتصال فيديو فوري'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'audio',
          child: Row(
            children: [
              const Icon(Icons.call_outlined),
              SizedBox(width: 8.w),
              const Text('اتصال صوتي فوري'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'schedule',
          child: Row(
            children: [
              SvgPicture.asset(Assets.svgsInactiveScheduled, height: 20.h),
              SizedBox(width: 8.w),
              const Text('جدولة مكالمة'),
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
          context.read<ScheduledCubit>().getScheduledCalls();
        }
      } else {
        context.read<CallsCubit>().startCallSession(
              receiverId: contact.userId,
              type: value == 'video' ? 'video' : 'audio',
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
            color: Colors.grey.shade100,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: 40.w,
          height: 10.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    );
  }
}
