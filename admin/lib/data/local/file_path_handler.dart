import 'dart:io';

import 'package:path/path.dart' as p;

class FilePathHandler{

  String getExtension(File f) => p.extension(f.path);

  bool isVideo(File f){
    String ex = getExtension(f);
    return ex == vid1 || ex == vid2;
  }

  String vid1 = ".mp4";
  String vid2 = ".mov";

}