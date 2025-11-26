import 'package:cached_network_image/cached_network_image.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CachedNetworkImageWrapper extends StatelessWidget {
  const CachedNetworkImageWrapper({
    required this.imageUrl,
    super.key,
    this.height,
    this.width,
    this.fit,
  });

  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: fit,
      /*progressIndicatorBuilder: (_, __, downloadProgress) => Skeletonizer(
        child: Image.network(imageUrl),
      ),*/
      errorWidget: (_, __, ___) => Image.asset(
        AppImages.images.placeholder.path,
        fit: BoxFit.cover,
      ),
    );
  }
}
