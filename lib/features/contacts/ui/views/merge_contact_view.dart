import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';

class MergeContactView extends StatelessWidget {
  const MergeContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text("حفظ", style: TextStyle(color: Colors.white)),
                    ),
                    Text(
                      "اضف الى جهات اتصالك",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                // Fields (Simplified relative to Add Contact for brevity, but matching design)
                _buildTextField("الاسم الاول"),
                SizedBox(height: 10.h),
                _buildTextField("الاسم الاخير"),
                SizedBox(height: 10.h),
                _buildPhoneField(),
                SizedBox(height: 20.h),

                ExpansionTile(
                  title: Text(
                    "حفظ الى الجهاز و حساب جوجل",
                    textAlign: TextAlign.right,
                  ),
                  leading: Icon(Icons.keyboard_arrow_down),
                  trailing: CircleAvatar(
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=12",
                    ),
                  ),
                ),

                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text("المزيد"),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                        ),
                        child: Text(
                          "دمج مع اتصال سابق",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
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
    return TextField(
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: "رقم الجوال",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        suffixIcon: Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.flag),
        ),
      ),
    );
  }
}
