import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/comment_row_builder.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import 'comment_review_picker.dart';
import 'image_box.dart';
import 'rating_bar.dart';

class PastCustomerComments extends StatelessWidget {
  const PastCustomerComments({
    super.key,
    required this.isLoading,
    required this.comments,
    this.onRating,
    this.onSeeAll,
  });
  final bool isLoading;
  final List<OrderComment> comments;
  final VoidCallback? onSeeAll;
  final Function(BuildContext, double, double, String, String)? onRating;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.lastComments.tr(),
                style: context.textTheme.titleLarge,
              ),
            ),
            if (onSeeAll != null)
              TextButton(
                onPressed: onSeeAll,
                child: Text(AppStrings.all.tr()),
              )
          ],
        ),
        if (onSeeAll == null) AppSize.s20.height,
        if (!isLoading && comments.isEmpty)
          Center(child: Text(AppStrings.noComment.tr())),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
            crossAxisSpacing: AppSize.s10,
            mainAxisSpacing: AppSize.s20,
            childAspectRatio: 0.81.spMax,
          ),
          itemCount: isLoading ? 2 : comments.length,
          itemBuilder: (context, index) {
            if (isLoading) {
              return ShimmerHelpers.getBoxShimmer(height: 0, width: 0);
            }
            return CommentItemBuilder(
              comment: comments[index],
              isFirstTime: false,
              loadingReview: false,
              onRating: onRating,
            );
          },
        ),
      ],
    );
  }
}

class CommentItemBuilder extends StatelessWidget {
  const CommentItemBuilder({
    super.key,
    required this.comment,
    required this.isFirstTime,
    required this.loadingReview,
    this.onRating,
  });
  final OrderComment comment;
  final bool isFirstTime;
  final bool loadingReview;
  final Function(BuildContext, double, double, String, String)? onRating;

  Review? getReviewBefore() {
    for (var item in comment.reviews) {
      if (item.imageOrder == "before") {
        return item;
      }
    }
    return null;
  }

  Review? getReviewAfter() {
    for (var item in comment.reviews) {
      if (item.imageOrder == "after") {
        return item;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p10,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          /* -------------------------------------------------------------------------- */
          /*                              Employee Builder                              */
          /* -------------------------------------------------------------------------- */
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(
                (comment.employee?.image).orEmpty(),
              ),
            ),
            title: Text(
              (comment.employee?.enName).orEmpty(),
            ),
            subtitle: Text(
              (comment.employee?.role).orEmpty(),
            ),
            trailing:
                onRating == null || getReviewAfter() != null || loadingReview
                    ? null
                    : TextButton.icon(
                        onPressed: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          useSafeArea: true,
                          builder: (context) => Align(
                            child: CommentReviewPicker(
                              imageBefore: comment.imageBeforeUrl,
                              imageAfter: comment.imageAfterUrl,
                              onlyAfter: isFirstTime,
                              onSubmit: (
                                before,
                                after,
                                commentBefore,
                                commentAfter,
                              ) =>
                                  onRating?.call(
                                context,
                                before,
                                after,
                                commentBefore,
                                commentAfter,
                              ),
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.star_half_rounded),
                        label: Text(
                          AppStrings.addReview.tr(),
                        ),
                      ),
          ),
          Text(
            comment.content,
            style: context.textTheme.titleMedium,
          ),
          AppSize.s10.height,
          /* -------------------------------------------------------------------------- */
          /*                                   Before                                   */
          /* -------------------------------------------------------------------------- */

          if (comment.imageBeforeUrl.isNotEmpty) ...[
            Text(
              AppStrings.imageBefore.tr(),
              style: context.textTheme.labelMedium,
            ),
            AppSize.s5.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommentImageBoxBuilder(url: comment.imageBeforeUrl),
                if (getReviewBefore() != null || loadingReview) ...[
                  AppSize.s20.width,
                  Expanded(
                    child: ConditionalBuilder(
                      condition: loadingReview,
                      builder: (context) =>
                          ShimmerHelpers.getTextShimmer(width: AppSize.s150),
                      fallback: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getReviewBefore()!.commentBefore,
                            style: context.textTheme.titleSmall,
                          ),
                          CommentRatingBarBuilder(
                            ignoreGestures: true,
                            rating: getReviewBefore()!.rating.toDouble(),
                            onChange: (_) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
            AppSize.s10.height
          ],
          /* -------------------------------------------------------------------------- */
          /*                                    After                                   */
          /* -------------------------------------------------------------------------- */
          if (comment.imageAfterUrl.isNotEmpty) ...[
            Text(
              AppStrings.imageAfter.tr(),
              style: context.textTheme.labelMedium,
            ),
            AppSize.s5.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommentImageBoxBuilder(url: comment.imageAfterUrl),
                if (getReviewAfter() != null || loadingReview) ...[
                  AppSize.s20.width,
                  Expanded(
                    child: ConditionalBuilder(
                      condition: loadingReview,
                      builder: (context) =>
                          ShimmerHelpers.getTextShimmer(width: AppSize.s150),
                      fallback: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getReviewAfter()!.commenAfter,
                            style: context.textTheme.titleSmall,
                          ),
                          CommentRatingBarBuilder(
                            ignoreGestures: true,
                            rating: getReviewAfter()!.rating.toDouble(),
                            onChange: (_) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
            AppSize.s10.height
          ],

          /* -------------------------------------------------------------------------- */
          /*                                 Reviewd By                                 */
          /* -------------------------------------------------------------------------- */
          if (getReviewAfter() != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.reviewed.tr(),
                  style: context.textTheme.labelMedium,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(
                      (comment.reviews.first.viewer?.image).orEmpty(),
                    ),
                  ),
                  title: Text(
                    (comment.reviews.first.viewer?.username).orEmpty(),
                  ),
                  subtitle: Text(
                    (comment.reviews.first.viewer?.role.name).orEmpty(),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
