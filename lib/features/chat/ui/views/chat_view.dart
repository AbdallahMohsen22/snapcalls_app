import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Assuming we might use SVGs or just Icons as per plan
import 'package:snapcalls_app/core/core.dart';
// If specific assets are needed, import generated assets. Using Icons for now as per plan/image lookalikes.

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(Icons.arrow_back_ios_new, size: 16.sp, color: Colors.white),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "احمد جمال",
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  SizedBox(width: 12.w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      "https://i.pravatar.cc/150?img=12",
                      width: 40.w,
                      height: 40.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Container(
                color: const Color(0xFFF9F9F9), // Light background for chat area
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  children: [
                    _buildMyMessage(
                      context,
                      "انا",
                      "ذلك العقار كم سعره من فضلك؟",
                      "6:49 PM",
                      "https://i.pravatar.cc/150?img=3"
                    ),
                    SizedBox(height: 20.h),
                    _buildOpponentMessage(
                      context,
                      "Ahmed Gamal",
                      "سعره الحالي 50000 ريال سعودي",
                      "6:49 PM",
                      "https://i.pravatar.cc/150?img=12"
                    ),
                    SizedBox(height: 20.h),
                    _buildMyMessage(
                      context,
                      "انا",
                      "اووه انه غال جدا الا يمكنك تقليل المبالغ او تقديم تسهيل",
                      "6:49 PM",
                       "https://i.pravatar.cc/150?img=3"
                    ),
                    SizedBox(height: 20.h),
                    _buildOpponentMessage(
                      context,
                      "Ahmed Gamal",
                      "في الواقع لدي العديد من العروض الاخرى والتي تزيد من الثمن ف اتمنى لك حظا سعيدا",
                      "6:49 PM",
                      "https://i.pravatar.cc/150?img=12"
                    ),
                  ],
                ),
              ),
            ),

            // Input Area
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.attachment_outlined, color: Colors.grey.shade400),
                          SizedBox(width: 8.w),
                          Icon(Icons.camera_alt_outlined, color: Colors.grey.shade400),
                          Expanded(
                            child: TextField(
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: "الرسائل",
                                hintStyle: TextStyle(color: Colors.grey.shade400),
                                border: InputBorder.none, 
                              ),
                            ),
                          ),
                          Icon(Icons.emoji_emotions_outlined, color: Colors.grey.shade400),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.mic, color: Colors.white),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMyMessage(BuildContext context, String name, String message, String time, String imageUrl) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        width: 0.75.sw,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: const Color(0xFFE8E8E8), // Light grey
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
             Row(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                 SizedBox(width: 8.w),
               ],
             ),
             SizedBox(height: 8.h),
             Row(
               crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisAlignment: MainAxisAlignment.end,
               children: [
                  Flexible(
                   child: Text(
                     message,
                     textAlign: TextAlign.right,
                     style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                   ),
                 ),
                 SizedBox(width: 8.w),
                 ClipRRect(
                   borderRadius: BorderRadius.circular(8.r), // Squared avatar as per design
                   child: Image.network(imageUrl, width: 30.w, height: 30.h, fit: BoxFit.cover),
                 ),
               ],
             ),
             SizedBox(height: 8.h),
             Row(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Icon(Icons.done_all, size: 14.sp, color: Colors.green), // Checkmarks
                 SizedBox(width: 4.w),
                 Text(time, style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade600)),
               ],
             )
          ],
        ),
      ),
    );
  }

  Widget _buildOpponentMessage(BuildContext context, String name, String message, String time, String imageUrl) {
    return Align(
        alignment: Alignment.centerLeft, // Although arabic text is right-aligned, the bubble is on the left? No, usually chat puts my messages right, others left. The image shows bubbles on the left and right.
        // Image breakdown:
        // Top bubble (Me): Grey background, Right side.
        // Second bubble (Ahmed): White background, Left side.
        child: Container(
          width: 0.75.sw,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Name on left
            children: [
               Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
               SizedBox(height: 8.h),
               Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   ClipRRect(
                     borderRadius: BorderRadius.circular(8.r),
                     child: Image.network(imageUrl, width: 30.w, height: 30.h, fit: BoxFit.cover),
                   ),
                   SizedBox(width: 8.w),
                   Flexible(
                     child: Text(
                       message,
                       textAlign: TextAlign.right, // Arabic text reads right to left
                       style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                     ),
                   ),
                 ],
               ),
               SizedBox(height: 8.h),
               Row(
                 mainAxisSize: MainAxisSize.min,
                 children: [
                    Icon(Icons.done_all, size: 14.sp, color: Colors.green),
                    SizedBox(width: 4.w),
                    Text(time, style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade600)),
                 ],
               )
            ],
          ),
        ),
    );
  }
}
