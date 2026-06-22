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
        withData: kIsWeb, // السطر ده سحري: بيجبر المتصفح يسحب البيانات نفسها مش المسار
      );
      if (file != null) {
        if (kIsWeb) return file.files.first; // على الويب هيرجع الملف بالبيانات
        return File(file.files.first.path!); // على الموبايل هيرجع المسار عادي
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
        withData: kIsWeb,
      );
      if (file != null) {
        if (kIsWeb) return file.files.first;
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
        withData: kIsWeb,
      );

      if (file != null) {
        if (kIsWeb) return file.files.first;
        return File(file.files.first.path!);
      }
    } catch (e) {
      throw Error.safeToString(e.toString());
    }
    return null;
  }
}