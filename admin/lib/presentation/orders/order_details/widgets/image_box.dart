
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';

import '../../../resources/values_manager.dart';

class CommentImageBoxBuilder extends StatelessWidget {
  const CommentImageBoxBuilder({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showImageViewer(
        context,
        CachedNetworkImageProvider(url),
        doubleTapZoomable: true,
        swipeDismissible: true,
        useSafeArea: true,
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        width: AppSize.s100,
        height: AppSize.s80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.s10),
          image: DecorationImage(
            image: CachedNetworkImageProvider(url),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}


