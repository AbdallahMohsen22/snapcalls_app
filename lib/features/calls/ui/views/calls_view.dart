import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';

class CallsView extends StatelessWidget {
  const CallsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> calls = [
      {"name": "احمد", "status": "مكالمة فائتة", "time": "06:02 م", "type": "missed"},
      {"name": "سامي محمد", "status": "مكالمة صادرة", "time": "06:02 م", "type": "outgoing"},
      {"name": "سامي محمد", "status": "مكالمة صادرة", "time": "06:02 م", "type": "outgoing"},
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
             children: [
                Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=3"),
                    ),
                    Text(
                      "مرحبا، احمد", 
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                    ),
                     IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_outlined), 
                      style: IconButton.styleFrom(
                         backgroundColor: Colors.white,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                    ),
                 ],
               ),
               SizedBox(height: 20.h),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Text(context.tr.calls, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
                   Text(context.tr.viewAll, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                 ],
               ),
               SizedBox(height: 12.h),
               Expanded(
                 child: ListView.separated(
                    itemCount: calls.length,
                    separatorBuilder: (context, index) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                       final item = calls[index];
                       return Container(
                          padding: EdgeInsets.all(12.r),
                          decoration: BoxDecoration(
                               color: Colors.white,
                               borderRadius: BorderRadius.circular(16.r),
                               border: Border.all(color: Colors.blue.withOpacity(0.3)), // Blue border for standard
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8.r),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: const Icon(Icons.call_outlined, color: Colors.grey),
                              ),
                              SizedBox(width: 8.w),
                              Container(
                                padding: EdgeInsets.all(8.r),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: const Icon(Icons.videocam_outlined, color: Colors.grey),
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(item["name"], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: AppColors.primaryColor)),
                                  Row(
                                    children: [
                                      Text("${item["status"]} ${item["time"]}", style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                                      SizedBox(width: 4.w),
                                      Icon(
                                        item["type"] == "missed" ? Icons.call_missed : Icons.call_made,
                                        color: item["type"] == "missed" ? Colors.red : Colors.green,
                                        size: 14.sp
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(width: 12.w),
                              GestureDetector(
                                onTap: () {
                                  context.pushNamed(userProfilePageRoute);
                                },
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=${index + 10}"),
                                ),
                              )
                            ],
                          ),
                       );
                    },
                 ),
               ),
             ],
          ),
        ),
      ),
    );
  }
}
