
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../resources/color_manager.dart';
import '../../../resources/values_manager.dart';

class CommentRatingBarBuilder extends StatelessWidget {
  const CommentRatingBarBuilder(
      {super.key,
      required this.rating,
      this.ignoreGestures = false,
      required this.onChange});
  final double rating;
  final Function(double) onChange;
  final bool ignoreGestures;
  @override
  Widget build(BuildContext context) {
    return RatingBar(
      initialRating: rating,
      direction: Axis.horizontal,
      allowHalfRating: false,
      ignoreGestures: ignoreGestures,
      onRatingUpdate: onChange,
      itemCount: 5,
      itemSize: AppSize.s40,
      ratingWidget: RatingWidget(
        full: const Icon(
          Icons.star_rate_rounded,
          color: ColorManager.primary,
        ),
        half: const Icon(
          Icons.star_half_rounded,
          color: ColorManager.primary,
        ),
        empty: const Icon(
          Icons.star_rate_rounded,
          color: ColorManager.grey2,
        ),
      ),
    );
  }
}
