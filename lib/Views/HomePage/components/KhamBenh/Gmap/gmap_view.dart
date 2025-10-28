import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Gmap/mapUtils.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class gmap_View extends StatefulWidget {
  const gmap_View({Key? key}) : super(key: key);

  @override
  State<gmap_View> createState() => _gmap_ViewState();
}

class _gmap_ViewState extends State<gmap_View> {
  late GoogleMapController _googleMapController;
  static double _latitude = 0.0;
  static double _longitude = 0.0;
  final isLoadMap = false.obs;
  var _origin;
  var _destination;
  static CameraPosition? _initialCameraPosition =
      CameraPosition(target: LatLng(_latitude, _longitude), zoom: 11.5);
  var directions;
  void getLatLng() async {
    PhongKhamController pkCltr = Get.find();
    var res = await pkCltr.GetLatLngD001();
    if (res.Succeeded) {
      Map latlng = CommonFunts.convertTolowerAllkeys(res.Data);
      _latitude = double.parse(latlng['latitude']);
      _longitude = double.parse(latlng['longitude']);
      isLoadMap.value = true;
      _initialCameraPosition =
          CameraPosition(target: LatLng(_latitude, _longitude), zoom: 11.5);
      fmsMarker = Marker(
          markerId: const MarkerId('home-Id'),
          infoWindow: InfoWindow(title: ''),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          position: LatLng(_latitude, _longitude));
    }
  }

  Marker fmsMarker = Marker(
      markerId: const MarkerId('home-Id'),
      infoWindow: InfoWindow(title: ''),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      position: LatLng(_latitude, _longitude));
  // position: LatLng(10.806914240622294, 106.71146071248737)
  void dispose() {
    _googleMapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getLatLng();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            keyLang.a_97_ChiDuong.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: Stack(
          alignment: Alignment.center,
          children: [
            Obx(() => Visibility(
                  visible: isLoadMap.value,
                  child: GoogleMap(
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    initialCameraPosition: _initialCameraPosition!,
                    onMapCreated: (contrler) => _googleMapController = contrler,
                    //mapType: MapType.normal,
                    markers: {
                      fmsMarker,
                      if (_origin != null) _origin,
                      if (_destination != null) _destination
                    },
                    polylines: {
                      if (directions != null)
                        Polyline(
                          polylineId: const PolylineId('overview_polyline'),
                          color: Colors.red,
                          width: 5,
                          points: directions.polylinePoints
                              .map((e) => LatLng(e.latitude, e.longitude))
                              .toList(),
                        ),
                    },
                    onLongPress: (LatLng) {
                      //_addMarker(LatLng); //đang lỗi
                    },
                  ),
                )),
            if (directions != null)
              Positioned(
                top: 20.0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6.0,
                    horizontal: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.yellowAccent,
                    borderRadius: BorderRadius.circular(20.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        offset: Offset(0, 2),
                        blurRadius: 6.0,
                      )
                    ],
                  ),
                  child: Text(
                    '${directions.totalDistance}, ${directions.totalDuration}',
                    style: const TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            // _googleMapController.animateCamera(
            //     CameraUpdate.newCameraPosition(_initialCameraPosition));
            // try {
            //   DirectionsRepository direcRopo = DirectionsRepository();

            //   final _direct = awapit direcRopo.getDirections(
            //       origin: LatLng(10.806893163509574, 106.71147144132325),
            //       destination: LatLng(10.806893163509574, 106.71147144132325));
            //   setState(() {
            //     directions = _direct!;
            //   });
            // } catch (e) {
            //   print(e);
            // }

            await MapUtils.OpenMap(lat: _latitude, long: _longitude);
          },
          backgroundColor: Theme.of(context).primaryColor,
          foregroundColor: Colors.black,
          child: const Icon(
            Icons.directions,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // void _addMarker(LatLng pos) async {
  //   if (_origin == null || (_origin != null && _destination != null)) {
  //     setState(() {
  //       _origin = Marker(
  //           markerId: const MarkerId('originId'),
  //           infoWindow: InfoWindow(title: 'Origin'),
  //           icon: BitmapDescriptor.defaultMarkerWithHue(
  //               BitmapDescriptor.hueGreen),
  //           position: pos);
  //       directions != null
  //           ? CameraUpdate.newLatLngBounds(directions.bounds, 100)
  //           : CameraUpdate.newCameraPosition(_initialCameraPosition!);
  //     });

  //     _destination = null;
  //   } else {
  //     setState(() {
  //       _destination = Marker(
  //           markerId: const MarkerId('destinationID'),
  //           infoWindow: InfoWindow(title: 'Destination'),
  //           icon:
  //               BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
  //           position: pos);
  //     });
  //   }
  //   // DirectionsRepository direcRopo = DirectionsRepository();

  //   // final _direct = await direcRopo.getDirections(
  //   //     origin: (_origin as Marker).position, destination: pos);
  //   // setState(() {
  //   //   directions = _direct!;
  //   // });
  // }
}
