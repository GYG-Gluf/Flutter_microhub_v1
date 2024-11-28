import 'package:url_launcher/url_launcher_string.dart';

class AppUrlLauncher {
  static void openGoogleMaps() {}

  static Future<void> launchPhoneCaller(String phone) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone,
    );
    if (!await launchUrlString(phoneUri.toString())) {
      throw 'Could not open mobile caller.';
    }
  }



  static  Future<void> launchUrl(String googleUrl) async {

    if (!await launchUrlString(googleUrl, mode: LaunchMode.externalNonBrowserApplication)) {
      if (!await launchUrlString(googleUrl, mode: LaunchMode.inAppWebView)) {
        throw 'Could not open the map.';
      }
    }
  }


  static Future<void> launchGoogleMaps(String latitude, String longitude ) async {

    String googleUrl = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (!await launchUrlString(googleUrl,
        mode: LaunchMode.externalNonBrowserApplication)) {
      if (!await launchUrlString(googleUrl, mode: LaunchMode.inAppWebView)) {
        throw 'Could not open the map.';
      }
    }
  }
  
}