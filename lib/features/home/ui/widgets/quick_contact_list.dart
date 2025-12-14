import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_contact_with_image_dialog.dart';



class QuickContactList extends StatefulWidget {
  const QuickContactList({super.key});

  @override
  State<QuickContactList> createState() => _QuickContactListState();
}

class _QuickContactListState extends State<QuickContactList> {
  int selectedIndex = 0;
  final List<String> categories = ['الكل', 'العائلة', 'الاصدقاء', 'المنزل', 'العمل'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1, // +1 for "+" button
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
            if(index == categories.length) {
               return GestureDetector(
                 onTap: () {
                   showDialog(context: context, builder: (context) => const AddContactWithImageDialog());
                 },
                 child: Container(
                   width: 40.w,
                   decoration: BoxDecoration(
                     border: Border.all(color: AppColors.primaryColor),
                     borderRadius: BorderRadius.circular(8.r),
                   ),
                   child: const Icon(Icons.add, color: AppColors.primaryColor),
                 ),
               );
            }
            final isSelected = selectedIndex == index;
            return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                 color: isSelected ? AppColors.primaryColor : Colors.white,
                 borderRadius: BorderRadius.circular(8.r),
                 border: Border.all(color: isSelected ? AppColors.primaryColor : Colors.grey.shade300),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
