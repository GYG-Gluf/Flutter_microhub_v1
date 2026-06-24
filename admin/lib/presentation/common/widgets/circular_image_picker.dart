import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../data/local/file_picker.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class CircularImagePicker extends StatelessWidget {
  const CircularImagePicker({
    super.key,
    this.selected,
    required this.onPick,
    this.url,
  });

  final String? url;
  final dynamic selected;
  final Function(dynamic) onPick;

  AppFilePicker get _filePicker => instance<AppFilePicker>();

  @override
  Widget build(BuildContext context) {
    ImageProvider? imageProvider;

    if (selected != null) {
      if (kIsWeb && selected is Uint8List) {
        imageProvider = MemoryImage(selected);
      } else if (selected is File) {
        imageProvider = FileImage(selected);
      }
    } else if (url != null) {
      imageProvider = CachedNetworkImageProvider(url!);
    }

    return GestureDetector(
      onTap: _onPickImage,
      child: CircleAvatar(
        radius: AppSize.s50,
        backgroundColor: ColorManager.offWhite,
        backgroundImage: imageProvider,
        child: selected != null || url != null
            ? null
            : SvgPicture.asset(SvgAssets.upload),
      ),
    );
  }

  void _onPickImage() {
    _filePicker.pickSingleImage().then(
      (image) {
        if (image == null) return;
        onPick.call(image);
      },
    );
  }
}