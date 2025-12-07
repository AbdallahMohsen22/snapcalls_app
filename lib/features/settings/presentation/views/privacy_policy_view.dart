import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    Text(
                      "سياسة الخصوصية",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      """
نحن نلتزم بحماية خصوصيتك وضمان سرية بياناتك في جميع الأوقات. باستخدامك لتطبيق اتصالاتك، فإنك توافق على البنود التالية:

1. جمع المعلومات:
نقوم بجمع الحد الأدنى من البيانات اللازمة لتفعيل حسابك (الاسم، رقم الهاتف، البريد الإلكتروني، جهات الاتصال بإذن منك).

2. استخدام البيانات:
تستخدم المعلومات فقط لتحسين تجربة الاستخدام وتوفير الخدمات المطلوبة (مثل المكالمات، الإشعارات، وإدارة الحساب).

3. حماية البيانات:
يتم تشفير جميع المكالمات والمراسلات باستخدام تقنيات End-to-End Encryption لضمان سرية المحتوى.

4. مشاركة المعلومات:
لا نشارك بياناتك مع أي جهة خارجية إلا وفقًا للقانون أو بموافقتك الصريحة.

5. حقوق المستخدم:
يمكنك في أي وقت تعديل بياناتك أو حذف حسابك نهائيًا من الإعدادات.

6. التحديثات:
قد نقوم بتحديث سياسة الخصوصية من وقت لآخر، وسيتم إخطارك بأي تغيير عبر التطبيق.
""",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
