import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CachedNetworkImageWrapper extends StatelessWidget {
  const CachedNetworkImageWrapper({
    required this.imageUrl,
    super.key,
    this.height,
    this.width,
    this.fit,
    this.useAvatarPlaceholder = false,
  });

  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool useAvatarPlaceholder;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: fit,
      errorWidget: (_, __, ___) => useAvatarPlaceholder
          ? Container(
              color: Colors.grey.shade200,
              child: Icon(
                Icons.person,
                size: (height ?? 24.r) * 0.7,
                color: Colors.grey.shade400,
              ),
            )
          : Icon(
              Icons.person,
              color: AppColors.primaryColor,
              size: 24.sp,
            ),
    );
  }
}
