import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';

class AddContactView extends StatelessWidget {
  const AddContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5), // Modal style
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "اضف الى جهات اتصالك",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(height: 20.h),
                Container(
                  height: 100.h,
                  width: 100.h,
                  decoration: BoxDecoration(
                    color: AppColors.cardBorder,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Icon(
                    Icons.image,
                    size: 50.r,
                    color: AppColors.textMuted,
                  ),
                ),
                SizedBox(height: 20.h),
                _buildTextField("الاسم الاول"),
                SizedBox(height: 10.h),
                _buildTextField("الاسم الاخير"),
                SizedBox(height: 10.h),
                _buildPhoneField(),
                SizedBox(height: 10.h),
                _buildPhoneField(),
                SizedBox(height: 10.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "اضف رقم جوال",
                    style: TextStyle(color: AppColors.primaryColor),
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 100.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderStrong),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.topRight,
                  padding: EdgeInsets.all(8.r),
                  child: Text(
                    "ملاحظات",
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                ),
                SizedBox(height: 10.h),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.end,
                //   children: [
                //     Text("اضف الى الطوارئ", style: TextStyle(color: AppColors.errorColor, fontWeight: FontWeight.bold)),
                //     Checkbox(value: false, onChanged: (v) {}, activeColor: AppColors.errorColor,),
                //   ],
                // ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text(
                        "البريد الالكتروني",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text(
                        "تاريخ الميلاد",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                    ),
                    child: Text(
                      "العنوان",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                    child: Text(
                      "حفظ",
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        labelText: hint,
      ),
    );
  }

  Widget _buildPhoneField() {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.remove_circle_outline, color: AppColors.errorColor),
        ),
        Expanded(
          child: TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: "رقم الجوال",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.flag), // Placeholder for Flag
              ),
            ),
          ),
        ),
      ],
    );
  }
}
