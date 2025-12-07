import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';
import 'package:snapcalls_app/generated/assets.dart';

class AddContactDialog extends StatefulWidget {
  const AddContactDialog({super.key});

  @override
  State<AddContactDialog> createState() => _AddContactDialogState();
}

class _AddContactDialogState extends State<AddContactDialog> {
  bool isEmergency = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch, 
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                    ),
                    child: Text("حفظ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp)),
                  ),
                  Text("اضف الى جهات الاتصال", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
                ],
              ),
              SizedBox(height: 30.h),
              
              // Image Placeholder
              Center(
                child: Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20.r)
                  ),
                  child: Icon(Icons.image_outlined, size: 60.r, color: Colors.grey.shade400),
                ),
              ),
              
              SizedBox(height: 20.h),
              _buildLabel("الاسم الاول"),
              SizedBox(height: 8.h),
              CustomFormField(hintText: "الاسم الاول", fillColor: Colors.white, borderColor: Colors.grey.shade300),
              
              SizedBox(height: 16.h),
              _buildLabel("الاسم الاخير"),
              SizedBox(height: 8.h),
              CustomFormField(hintText: "الاسم الاخير", fillColor: Colors.white, borderColor: Colors.grey.shade300),
      
              SizedBox(height: 16.h),
              _buildLabel("رقم الجوال"),
              SizedBox(height: 8.h),
              _buildPhoneField(),
      
              SizedBox(height: 16.h),
              _buildLabel("رقم الجوال"),
              SizedBox(height: 8.h),
              _buildPhoneField(),
      
              SizedBox(height: 12.h),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {}, 
                  child: Text("اضف رقم جوال", style: TextStyle(color: AppColors.primaryColor, fontSize: 14.sp)),
                ),
              ),
      
              SizedBox(height: 12.h),
              _buildLabel("ملاحظات"),
              SizedBox(height: 8.h),
              CustomFormField(
                hintText: "ملاحظات", 
                maxLines: 4, 
                fillColor: Colors.white, 
                borderColor: Colors.grey.shade300
              ),
              
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text("اضف الى الطوارئ", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16.sp)),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: () {
                       setState(() {
                         isEmergency = !isEmergency;
                       });
                    },
                    child: Container(
                      width: 24.w, height: 24.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red, width: 2), 
                        borderRadius: BorderRadius.circular(6.r),
                        color: isEmergency ? Colors.red : Colors.transparent,
                      ),
                      child: isEmergency ? Icon(Icons.check, size: 16.sp, color: Colors.white) : null,
                    ),
                  )
                ],
              ),
              
              SizedBox(height: 30.h),
              Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                alignment: WrapAlignment.center,
                children: [
                   _buildOptionButton("العنوان"),
                   _buildOptionButton("البريد الالكتروني"),
                   _buildOptionButton("تاريخ الميلاد"),
                ],
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
     return Align(
       alignment: Alignment.centerRight,
       child: Text(text, style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
     );
  }

  Widget _buildPhoneField() {
    return Row(
      children: [
        Container(
           padding: EdgeInsets.all(6.r),
           decoration: BoxDecoration(
             shape: BoxShape.circle,
             border: Border.all(color: Colors.red),
           ),
           child: Icon(Icons.remove, color: Colors.red, size: 24.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12.r),
              color: Colors.white,
            ),
            child: Row(
               children: [
                 Icon(Icons.flag, color: Colors.green, size: 24.sp), // Placeholder for flag
                 SizedBox(width: 12.w),
                 Expanded(
                   child: TextField(
                     textAlign: TextAlign.right,
                     decoration: InputDecoration(
                       hintText: "رقم الجوال",
                       border: InputBorder.none,
                       hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                       contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                     ),
                   ),
                 )
               ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildOptionButton(String label) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(label, style: TextStyle(color: Colors.white, fontSize: 14.sp, fontWeight: FontWeight.bold)),
    );
  }
}
