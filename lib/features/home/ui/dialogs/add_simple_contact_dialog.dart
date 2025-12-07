import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';


class AddSimpleContactDialog extends StatelessWidget {
  const AddSimpleContactDialog({super.key});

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
                  Text("اضف الى جهات اتصالك", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),

                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                      minimumSize: Size(50.w, 36.h), // Prevent infinite width
                    ),
                    child: Text("حفظ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp)),
                  ),

                ],
              ),
              SizedBox(height: 30.h),

              _buildLabel("الاسم الاول"),
              SizedBox(height: 8.h),
              CustomFormField(hintText: "الاسم الاول", fillColor: Colors.white, borderColor: Colors.grey.shade300),

              SizedBox(height: 16.h),
              _buildLabel("الاسم الاخير"),
              SizedBox(height: 8.h),
              CustomFormField(hintText: "الاسم الاخير", fillColor: Colors.white, borderColor: Colors.grey.shade300),

              Text(
              "رقم الجوال",
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: const Color.fromARGB(255, 176, 176, 176),
              ),
            ),
              SizedBox(height: 8.h),
              CustomFormField(
                onChanged: (phone) {
                  //phoneController.text = phone;
                },
                //label: S.of(context).phoneNumber,
                nextAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                preIcon: CountryCodePicker(
                  initialSelection: 'SA',
                  favorite: const ['966', 'SA'],
                  onChanged: (code) {

                  },
                  onInit: (code) {

                  },
                  textStyle: CustomTextStyle.kTextStyleF12,
                ),
              ),

              SizedBox(height: 20.h),
              Row(
                children: [
                  const Icon(Icons.keyboard_arrow_up, color: Colors.grey),

                  CircleAvatar(
                    backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=12"), // Placeholder
                    radius: 16.r,
                  ),

                  SizedBox(width: 12.w),
                  Text("حفظ الى الجهاز و حساب جوجل", style: TextStyle(color: Colors.grey, fontSize: 14.sp)),

                ],
              ),
              
              SizedBox(height: 30.h),
              Row(
                children: [
                   Expanded(
                     flex: 2,
                     child: OutlinedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))
                      ),
                      child: Text("دمج مع اتصال سابق", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                     ),
                   ),
                   SizedBox(width: 12.w),
                   Expanded(
                     child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        side: BorderSide(color: Colors.grey.shade400)
                      ),
                      child: Text("المزيد", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14.sp)),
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

  Widget _buildLabel(String text) {
     return Align(
       alignment: Alignment.centerRight,
       child: Text(text, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
     );
  }

  Widget _buildPhoneField() {
    return Container(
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
    );
  }
}
