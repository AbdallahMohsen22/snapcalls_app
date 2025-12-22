import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/shared/widgets/cached_network_image_wrapper.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';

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
    return BlocBuilder<ContactsCubit, ContactsState>(
      buildWhen: (previous, current) => current is Loading || current is Loaded || current is Error,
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
                itemCount: contacts.length + 1,
                separatorBuilder: (context, index) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildAllItem();
                  }
                  final contact = contacts[index - 1];
                  return _buildContactItem(contact);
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
                color: Color(0xFF00E676), // Bright green like in the image
              ),
            ),
            Positioned(
              top: 2.r,
              right: 2.r,
              child: Container(
                width: 12.r,
                height: 12.r,
                decoration: BoxDecoration(
                  color: Colors.green, // This should probably be a transparent or different green if it's already green, but following the "dot" design
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.r),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(
          "الكل",
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildContactItem(ContactModel contact) {
    return Column(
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
            contact.name.split(' ').first, // Show only first name to match image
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
    );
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
