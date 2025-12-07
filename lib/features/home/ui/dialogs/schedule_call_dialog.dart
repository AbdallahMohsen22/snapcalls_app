import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';

class ScheduleCallDialog extends StatefulWidget {
  const ScheduleCallDialog({super.key});

  @override
  State<ScheduleCallDialog> createState() => _ScheduleCallDialogState();
}

class _ScheduleCallDialogState extends State<ScheduleCallDialog> {
  int selectedType = 1; // 0: All, 1: Audio, 2: Video (Default Audio as per image)

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
               Text("جدولة مكالمة", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
               SizedBox(height: 20.h),
               
               // Toggle Buttons
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                    _buildTypeButton("فيديو", 2),
                    SizedBox(width: 8.w),
                    _buildTypeButton("مكالمة صوتية", 1), // Selected in image
                    // SizedBox(width: 8.w),
                    // _buildTypeButton("الكل", 0),
                 ],
               ),
               SizedBox(height: 20.h),
          
               CustomFormField(
                 hintText: "الوقت", 
                 fillColor: Colors.white, 
                 borderColor: Colors.grey.shade400,
                 suffixIcon: const Icon(Icons.access_time, color: Colors.grey),
               ),
               SizedBox(height: 12.h),
          
               CustomFormField(
                 hintText: "التاريخ", 
                 fillColor: Colors.white, 
                 borderColor: Colors.grey.shade400,
                 suffixIcon: const Icon(Icons.calendar_today_outlined, color: Colors.grey),
               ),
               SizedBox(height: 12.h),
          
               CustomFormField(
                 hintText: "مدة المكالمة", 
                 fillColor: Colors.white, 
                 borderColor: Colors.grey.shade400,
                 suffixIcon: const Icon(Icons.timer_outlined, color: Colors.grey),
               ),
               SizedBox(height: 12.h),
          
               Container(
                 height: 120.h,
                 //padding: EdgeInsets.symmetric(horizontal: 12.w),
                 decoration: BoxDecoration(
                   border: Border.all(color: Colors.grey.shade400),
                   borderRadius: BorderRadius.circular(12.r),
                 ),
                 child: TextField(
                   textAlign: TextAlign.right,
                   maxLines: 5,
                   decoration: InputDecoration(
                     hintText: "سبب الاتصال",
                     border: InputBorder.none,
                     hintStyle: TextStyle(color: Colors.grey.shade300),
                   ),
                 ),
               ),
               
               SizedBox(height: 20.h),
               Row(
                 children: [
                   Expanded(
                     child: OutlinedButton(
                       onPressed: () => Navigator.pop(context), // Logic to schedule
                       style: ElevatedButton.styleFrom(
                         backgroundColor: AppColors.primaryColor,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                         padding: EdgeInsets.symmetric(vertical: 12.h),
                       ),
                       child: Text("تأكيد", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp)),
                     ),
                   ),
                   SizedBox(width: 12.w),
                   Expanded(
                     child: OutlinedButton(
                       onPressed: () => Navigator.pop(context),
                       style: OutlinedButton.styleFrom(
                         side: BorderSide(color: Colors.grey.shade300),
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                         padding: EdgeInsets.symmetric(vertical: 12.h),
                       ),
                       child: Text("الغاء", style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                     ),
                   ),
          
          
                 ],
               )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String label, int index) {
    final isSelected = selectedType == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.white,
          border: Border.all(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          label, 
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primaryColor, 
            fontWeight: FontWeight.bold,
            fontSize: 12.sp
          ),
        ),
      ),
    );
  }
}
