import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../data/local/file_picker.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class CircularImagePicker extends StatelessWidget {
  const CircularImagePicker(
      {super.key, this.selected, required this.onPick, this.url});
  final String? url;
  final File? selected;
  final Function(File) onPick;

  AppFilePicker get _filePicker => instance<AppFilePicker>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onPickImage,
      child: CircleAvatar(
        radius: AppSize.s50,
        backgroundColor: ColorManager.offWhite,
        backgroundImage: selected == null
            ? (url == null ? null : CachedNetworkImageProvider(url!))
            : FileImage(selected!),
        child: selected != null || url != null
            ? null
            : SvgPicture.asset(SvgAssets.upload),
      ),
    );
  }

  _onPickImage() {
    _filePicker.pickSingleImage().then(
      (image) {
        if (image == null) return;
        onPick.call(image);
      },
    );
  }
}
