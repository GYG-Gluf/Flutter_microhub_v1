import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/material.dart';

import '../../../domain/models/backend_models.dart';
import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';

class CommentRowBuilder extends StatelessWidget {
  const CommentRowBuilder({super.key, required this.comment});
  final OrderComment comment;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p20),
      decoration: BoxDecoration(
        color: ColorManager.grey1,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            comment.content,
            style: context.textTheme.titleLarge,
          ),
          AppSize.s20.height,
          Row(
            children: [
              Expanded(
                child: comment.imageBeforeUrl.isEmpty
                    ? const SizedBox()
                    : _ImageBoxBuilder(
                        title: AppStrings.imageBefore.tr(),
                        url: comment.imageBeforeUrl,
                      ),
              ),
              AppSize.s10.width,
              Expanded(
                child: _ImageBoxBuilder(
                  title: AppStrings.imageAfter.tr(),
                  url: comment.imageBeforeUrl,
                ),
              ),
            ],
          ),
          AppSize.s20.height,
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              IntlFormatter.dateTimeFormat(comment.createdAt),
              style: context.textTheme.labelMedium,
            ),
          )
        ],
      ),
    );
  }
}

class _ImageBoxBuilder extends StatelessWidget {
  const _ImageBoxBuilder({super.key, required this.url, required this.title});
  final String title;
  final String url;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: context.textTheme.labelMedium,
        ),
        AppSize.s10.height,
        GestureDetector(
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
            height: AppSize.s70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSize.s8),
              image: DecorationImage(
                image: CachedNetworkImageProvider(url),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
