// import 'package:dio/dio.dart';
// import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Gmap/.env.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Gmap/Directions.dart';

// class DirectionsRepository {
//   static const String BaseUrl =
//       'https://maps.googleapis.com/maps/api/directions/json?';
//   final Dio _dio;

//   DirectionsRepository({Dio? dio}) : _dio = dio ?? Dio();

//   Future<Directions?> getDirections({
//     required LatLng origin,
//     required LatLng destination,
//   }) async {
//     final response = await _dio.get(
//       BaseUrl,
//       queryParameters: {
//         'origin': '${origin.latitude},${origin.longitude}',
//         'destination': '${destination.latitude},${destination.longitude}',
//         'key': googleAPIKey,
//       },
//     );

//     // Check if response is successful
//     if (response.statusCode == 200) {
//       return Directions.fromMap(response.data);
//     }
//     return null;
//   }
// }
