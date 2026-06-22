import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/di.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:file_picker/file_picker.dart';

import '../../../data/local/file_picker.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class CircularImagePicker extends StatelessWidget {
  const CircularImagePicker(
      {super.key, this.selected, required this.onPick, this.url});
  final String? url;
  final dynamic selected; // تم التعديل لدعم الويب
  final Function(dynamic) onPick; // تم التعديل لدعم الويب

  AppFilePicker get _filePicker => instance<AppFilePicker>();
  
  @override
  Widget build(BuildContext context) {
    ImageProvider? imageProvider;
    
    if (selected != null) {
      if (kIsWeb && selected is PlatformFile) {
        imageProvider = MemoryImage(selected.bytes!); // عرض الصورة من البيانات على الويب
      } else if (selected is File) {
        imageProvider = FileImage(selected as File); // عرض الصورة من المسار على الموبايل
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

  _onPickImage() {
    _filePicker.pickSingleImage().then(
      (image) {
        if (image == null) return;
        onPick.call(image);
      },
    );
  }
}