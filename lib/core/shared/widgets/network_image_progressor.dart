import 'package:cached_network_image/cached_network_image.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

class NetworkImageProgress extends StatelessWidget {

  const NetworkImageProgress({required this.downloadProgress, super.key});
  final DownloadProgress downloadProgress;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.secondaryGold,
        value: downloadProgress.progress,
      ),
    );
  }
}
