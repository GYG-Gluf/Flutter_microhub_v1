import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/di.dart';
import '../../../../data/local/file_picker.dart';
import '../../../resources/assets_manager.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';

class ReservationImagePicker extends StatelessWidget {
  const ReservationImagePicker({
    super.key,
    this.selected,
    this.title,
    this.subTitle,
    this.leading,
    this.enabled = true,
    required this.onPick,
  });
  final File? selected;
  final Function(File) onPick;
  final bool enabled;
  final String? title;
  final String? subTitle;
  final Widget? leading;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      constraints: BoxConstraints(
        maxWidth: AppConstants.maxScreenWidth.w + AppSize.s10,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p20,
        vertical: AppPadding.p8,
      ),
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: ListTile(
        onTap: enabled ? _onPickImage : null,
        contentPadding: EdgeInsets.zero,
        /* -------------------------------------------------------------------------- */
        /*                                   Leading                                  */
        /* -------------------------------------------------------------------------- */
        leading: leading ??
            Container(
              padding: const EdgeInsets.all(AppPadding.p10),
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(AppSize.s10),
              ),
              child: SvgPicture.asset(SvgAssets.upload),
            ),
        /* -------------------------------------------------------------------------- */
        /*                                    Title                                   */
        /* -------------------------------------------------------------------------- */
        title: Text(title ?? AppStrings.uploadImage.tr()),
        subtitle: Text(subTitle ?? AppStrings.requiredMsg.tr()),
        /* -------------------------------------------------------------------------- */
        /*                                  Trailing                                  */
        /* -------------------------------------------------------------------------- */
        trailing: selected == null
            ? null
            : Container(
                constraints: const BoxConstraints(maxWidth: AppSize.s60),
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius: BorderRadius.circular(AppSize.s5),
                  image: DecorationImage(
                    image: FileImage(selected!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
      ),
    );
  }

  AppFilePicker get _filePicker => instance<AppFilePicker>();

  _onPickImage() {
    _filePicker.pickSingleImage().then(
      (image) {
        if (image == null) return;
        onPick.call(image);
      },
    );
  }
}
