// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:snapcalls_app/core/core.dart';
//
// class YellowIconContainer extends StatelessWidget {
//   final String icon;
//   final Widget child;
//
//   const YellowIconContainer({required this.icon, required this.child, super.key,});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: context.customColors.secondaryColor,
//         border: Border.all(
//           color: context.customColors.secondaryColor,
//         ),
//         borderRadius: BorderRadius.all(
//           Radius.circular(
//             Dimensions.r5,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Padding(
//             padding:
//             const EdgeInsets.symmetric(horizontal: Dimensions.p8),
//             child: SvgPicture.asset(
//               icon,
//               height: 20.h,
//               width: 20.w,
//               color: Colors.white,
//             ),
//           ),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsetsDirectional.all(Dimensions.p8),
//               decoration: BoxDecoration(
//                 color: context.customColors.primaryColor,
//                 borderRadius: BorderRadius.all(
//                   Radius.circular(
//                     Dimensions.r5,
//                   ),
//                 ),
//               ),
//               child: child,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
