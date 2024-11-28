import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';

import '../../../common/widgets/app_button.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import 'image_box.dart';
import 'rating_bar.dart';

class CommentReviewPicker extends StatefulWidget {
  const CommentReviewPicker({
    super.key,
    required this.imageBefore,
    required this.imageAfter,
    required this.onlyAfter,
    required this.onSubmit,
  });
  final String imageBefore;
  final String imageAfter;
  final bool onlyAfter;
  final Function(double, double, String, String) onSubmit;

  @override
  State<CommentReviewPicker> createState() => CommentReviewPickerState();
}

class CommentReviewPickerState extends State<CommentReviewPicker> {
  double beforeRating = 0.0;
  double afterRating = 0.0;
  String commentBefore = "";
  String commentAfter = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(
            vertical: AppPadding.p20, horizontal: AppPadding.p30),
        children: [
          AppBar(
            title: Text(AppStrings.addReview.tr()),
          ),
          AppSize.s50.height,
          /* -------------------------------------------------------------------------- */
          /*                                   Before                                   */
          /* -------------------------------------------------------------------------- */
          if (!widget.onlyAfter) ...[
            Text(
              AppStrings.imageBefore.tr(),
              style: context.textTheme.labelMedium,
            ),
            AppSize.s5.height,
            Row(
              children: [
                CommentImageBoxBuilder(url: widget.imageBefore),
                AppSize.s20.width,
                Expanded(
                  child: Column(
                    children: [
                      CommentRatingBarBuilder(
                        rating: beforeRating,
                        onChange: (value) => setState(() {
                          beforeRating = value;
                        }),
                      ),
                    ],
                  ),
                )
              ],
            ),
            AppSize.s10.height,
            TextField(
              onChanged: (value) => setState(() {
                commentBefore = value;
              }),
              decoration: InputDecoration(
                hintText: AppStrings.comment.tr(),
              ),
            ),
            AppSize.s40.height,
          ],
          /* -------------------------------------------------------------------------- */
          /*                                    After                                   */
          /* -------------------------------------------------------------------------- */
          Text(
            AppStrings.imageAfter.tr(),
            style: context.textTheme.labelMedium,
          ),
          AppSize.s5.height,
          Row(
            children: [
              CommentImageBoxBuilder(url: widget.imageAfter),
              Expanded(
                child: Center(
                  child: CommentRatingBarBuilder(
                    rating: afterRating,
                    onChange: (value) => setState(() {
                      afterRating = value;
                    }),
                  ),
                ),
              )
            ],
          ),
          AppSize.s10.height,
          TextField(
            onChanged: (value) => setState(() {
              commentAfter = value;
            }),
            decoration: InputDecoration(
              hintText: AppStrings.comment.tr(),
            ),
          ),
          AppSize.s50.height,
          AppButton(
            text: AppStrings.submit.tr(),
            onPressed: afterRating == 0 ||
                    commentAfter.isEmpty &&
                        (!widget.onlyAfter ||
                            (beforeRating == 0) ||
                            commentBefore.isNotEmpty)
                ? null
                : () => widget.onSubmit(
                      beforeRating,
                      afterRating,
                      commentBefore,
                      commentAfter,
                    ),
          ),
        ],
      ),
    );
  }
}
