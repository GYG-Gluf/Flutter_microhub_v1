import 'dart:io';

import 'package:file_picker/file_picker.dart';

class AppFilePicker {
  final FilePicker _filePicker;
  AppFilePicker(this._filePicker);

  Future<File?> pickSingleImage() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.image,
      );
      if (file != null) return File(file.files.first.path!);
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }

  Future<File?> pickSingleVideo() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.video,
      );
      if (file != null) return File(file.files.first.path!);
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }

  Future<File?> pickPdf() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx'],
      );

      if (file != null) return File(file.files.first.path!);
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }
}
