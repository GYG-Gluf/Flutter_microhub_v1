import 'package:easybook/app/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/values_manager.dart';

class ShimmerHelpers {
  /* -------------------------------------------------------------------------- */
  /*                            Profile Image Avatar                            */
  /* -------------------------------------------------------------------------- */
  static Widget getProfileShimmer({final double? radius}) {
    return Shimmer.fromColors(
      baseColor: ColorManager.offWhite,
      highlightColor: ColorManager.grey2,
      direction:
          AppConstants.isArabic ? ShimmerDirection.rtl : ShimmerDirection.ltr,
      child: CircleAvatar(radius: radius),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Field Shimmer                               */
  /* -------------------------------------------------------------------------- */
  static Widget getFieldShimmer({bool? darkMode, double? borderRadius}) =>
      Shimmer.fromColors(
        baseColor: ColorManager.grey1,
        highlightColor: ColorManager.grey2,
        direction:
            AppConstants.isArabic ? ShimmerDirection.rtl : ShimmerDirection.ltr,
        child: TextField(
          enabled: false,
          decoration: InputDecoration(
            filled: true,
            fillColor: ColorManager.offWhite,
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(borderRadius ?? AppSize.s15)),
              borderSide: const BorderSide(color: ColorManager.transparent),
            ),
          ),
        ),
      );
  /* -------------------------------------------------------------------------- */
  /*                             Time Frame Shimmer                             */
  /* -------------------------------------------------------------------------- */
  static Widget getTimeFrameShimmer(BuildContext context,
          {bool? darkMode, double? borderRadius}) =>
      Column(
        children: [
          /* ---------------------------------- Days ---------------------------------- */
          SizedBox(
            height: AppSize.s50,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
              scrollDirection: Axis.horizontal,
              children: List.generate(
                7,
                (index) => Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  child: getBoxShimmer(
                    height: AppSize.s50,
                    borderRadius: AppSize.s14,
                    width: context.screen.width / 7 - 9,
                  ),
                ),
              ),
            ),
          ),
          AppSize.s40.height,

          /* --------------------------------- Periods -------------------------------- */
          Wrap(
            spacing: AppSize.s10,
            runSpacing: AppSize.s10,
            children: List.generate(
              24,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                child: getBoxShimmer(
                  height: AppSize.s40,
                  width: AppSize.s70,
                  borderRadius: AppSize.s40,
                ),
              ),
            ),
          )
        ],
      );

  /* -------------------------------------------------------------------------- */
  /*                            Address Item Shimmer                            */
  /* -------------------------------------------------------------------------- */
  static Widget getAddressItemShimmer({bool? darkMode}) => Column(
        children: [
          AppSize.s20.height,
          getTextShimmer(width: AppSize.s140),
          AppSize.s10.height,
          getTextShimmer(width: AppSize.s200),
          AppSize.s20.height,
        ],
      );

  /* -------------------------------------------------------------------------- */
  /*                            Service Item Shimmer                            */
  /* -------------------------------------------------------------------------- */
  static Widget getServiceItemShimmer({bool? darkMode}) => Column(
        children: [
          Shimmer.fromColors(
            baseColor: ColorManager.offWhite,
            highlightColor: ColorManager.grey2,
            direction: AppConstants.isArabic
                ? ShimmerDirection.rtl
                : ShimmerDirection.ltr,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: AppPadding.p30),
              decoration: BoxDecoration(
                color: ColorManager.offWhite,
                borderRadius: BorderRadius.circular(AppSize.s10),
              ),
            ),
          ),
          AppSize.s10.height,
          getTextShimmer(width: AppSize.s100),
          AppSize.s20.height,
        ],
      );

  /* -------------------------------------------------------------------------- */
  /*                                 Shimmer Box                                */
  /* -------------------------------------------------------------------------- */
  static Widget getBoxShimmer({
    required double width,
    required double height,
    double? borderRadius,
  }) =>
      Shimmer.fromColors(
        baseColor: ColorManager.offWhite,
        highlightColor: ColorManager.grey2,
        direction:
            AppConstants.isArabic ? ShimmerDirection.rtl : ShimmerDirection.ltr,
        child: Container(
          constraints: BoxConstraints.tightFor(width: width, height: height),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(borderRadius ?? AppSize.s20),
          ),
        ),
      );

  /* -------------------------------------------------------------------------- */
  /*                              List Tile Shimmer                             */
  /* -------------------------------------------------------------------------- */
  static Widget listTileLoading({bool? darkMode}) => Container(
        decoration: BoxDecoration(
          // border: Border.all(color: ColorManager.grey1),
          borderRadius: BorderRadius.circular(AppSize.s20),
        ),
        padding: const EdgeInsets.all(AppPadding.p12),
        margin: const EdgeInsets.only(bottom: AppMargin.m5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            getProfileShimmer(radius: AppSize.s22.r),
            AppSize.s10.width,
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                getTextShimmer(width: AppSize.s140.w),
                AppSize.s10.height,
                getTextShimmer(width: AppSize.s60.w),
              ],
            )
          ],
        ),
        // child: ListTile(
        //   leading: getProfileShimmer(radius: AppSize.s22),
        //   title: getTextShimmer(width: AppSize.s140),
        //   subtitle: getTextShimmer(width: AppSize.s60),
        // ),
      );

/* -------------------------------------------------------------------------- */
/*                                Text Shimmer                                */
/* -------------------------------------------------------------------------- */
  static Widget getTextShimmer({required double width, Alignment? align}) =>
      Shimmer.fromColors(
        baseColor: ColorManager.offWhite,
        highlightColor: ColorManager.grey2,
        direction:
            AppConstants.isArabic ? ShimmerDirection.rtl : ShimmerDirection.ltr,
        child: Align(
          alignment: align ?? AlignmentDirectional.centerStart,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: width,
            ),
            height: AppSize.s6,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSize.s4),
            ),
          ),
        ),
      );
}
