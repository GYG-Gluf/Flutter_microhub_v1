import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:file_picker/file_picker.dart';

class AppFilePicker {
  final FilePicker _filePicker;
  AppFilePicker(this._filePicker);

  Future<dynamic> pickSingleImage() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.image,
      );
      if (file != null) {
        if (kIsWeb) return file.files.first.bytes;
        return File(file.files.first.path!);
      }
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }

  Future<dynamic> pickSingleVideo() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.video,
      );
      if (file != null) {
        if (kIsWeb) return file.files.first.bytes;
        return File(file.files.first.path!);
      }
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }

  Future<dynamic> pickPdf() async {
    try {
      FilePickerResult? file = await _filePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx'],
      );

      if (file != null) {
        if (kIsWeb) return file.files.first.bytes;
        return File(file.files.first.path!);
      }
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }
}