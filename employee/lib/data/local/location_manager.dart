// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:lomixapatient/app/constants.dart';

// class LocationManager {
//   Future<bool> get isLocationServiceEnabled async =>
//       await Geolocator.isLocationServiceEnabled();

//   /* -------------------------------------------------------------------------- */
//   /*                            Get Current Location                            */
//   /* -------------------------------------------------------------------------- */
//   Future<Position> getCurrentLocation() async {
//     /* ----------------------------- Check Permision ---------------------------- */
//     await handlePermission();

//     /* -------------------------- Pick Current Location ------------------------- */
//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     return position;
//   }

//   /* -------------------------------------------------------------------------- */
//   /*                        Get Co-ordinates From Address                       */
//   /* -------------------------------------------------------------------------- */
//   Future<LatLng?> getPositionFromAddress(String address) async {
//     final result = await locationFromAddress(address);
//     if (result.isNotEmpty) {
//       final item = result.first;
//       return LatLng(item.latitude, item.longitude);
//     }

//     return null;
//   }

//   /* -------------------------------------------------------------------------- */
//   /*                        Get Address From Co-ordinates                       */
//   /* -------------------------------------------------------------------------- */
//   Future<String> getAddressFromCoordinates(
//     double latitude,
//     double longitude,
//   ) async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         latitude,
//         longitude,
//       );

//       Placemark placemark = placemarks.first;

//       return _handelAddress(placemark);
//     } catch (e) {
//       throw Error.safeToString('Failed to locate address');
//     }
//   }

//   Future<(String, String?, String?, String?, String?)>
//       getPlacemarkFromCoordinates(
//     double latitude,
//     double longitude,
//   ) async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         latitude,
//         longitude,
//       );

//       Placemark placemark = placemarks.first;
//       return _placemarkParts(placemark);
//     } catch (e) {
//       throw Error.safeToString('Failed to locate address');
//     }
//   }

//   String _handelAddress(Placemark placemark) {
//     final streetName = placemark.street;
//     final locality = placemark.locality;
//     final subLocality = placemark.subLocality;
//     final country = placemark.country;

//     String address = streetName ?? Constants.empty;
//     address += locality == null ? Constants.empty : ", $locality";
//     address += subLocality == null ? Constants.empty : ", $subLocality";
//     address += country == null ? Constants.empty : ", $country";

//     return address;
//   }

//   (String, String?, String?, String?, String?) _placemarkParts(
//       Placemark placemark) {
//     final address = _handelAddress(placemark);
//     final streetName = placemark.street;
//     final locality = placemark.locality;
//     final subLocality = placemark.subLocality;
//     final country = placemark.country;

//     return (address, streetName, locality, subLocality, country);
//   }

//   openSetting() async {
//     await Geolocator.openLocationSettings();
//   }

//   Future<bool> requestLocationPermission() async {
//     return await handlePermission().then((_) => true).catchError((_) => false);
//   }

//   Future<void> handlePermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await isLocationServiceEnabled;
//     if (!serviceEnabled) {
//       throw Error.safeToString('Location services are disabled');
//     }

//     permission = await Geolocator.checkPermission();

//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         throw Error.safeToString('Location permissions are denied');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       // Permissions are denied forever, handle appropriately.
//       throw Error.safeToString(
//           'Location permissions are permanently denied, we cannot request permissions.');
//     }
//   }

//   Future<LocationPermission> get checkPermissoin async => await Geolocator.checkPermission();
// }
