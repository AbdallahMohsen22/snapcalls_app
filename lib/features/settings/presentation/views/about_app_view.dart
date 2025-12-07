import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutAppView extends StatelessWidget {
  const AboutAppView({super.key});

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
                        "عن التطبيق",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        """
تطبيق اتصالاتك هو منصة تواصل حديثة تتيح لك إجراء مكالمات صوتية ومرئية عالية الجودة مع أصدقائك وزملائك في أي وقت ومن أي مكان.
يهدف التطبيق إلى توفير تجربة اتصال آمنة، سلسة، وسريعة، تجمع بين السهولة والاحترافية في واجهة واحدة.

يتيح لك التطبيق:
• إجراء مكالمات صوتية ومرئية بجودة عالية.
• إنشاء مجموعات للمكالمات الجماعية بسهولة.
• مزامنة جهات الاتصال وإدارتها داخل التطبيق.
• الاستفادة من باقات مجانية ومدفوعة تناسب احتياجاتك.
• التواصل في حالات الطوارئ عبر زر مخصص للاتصال السريع.

مع اتصالاتك، التواصل أصبح أقرب وأسهل وأكثر أمانًا.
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
             )
          ],
        ),
      ),
    );
  }
}
