// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:one_month_project/location_map_screen/location_function.dart';
//
// class LiveLocationScreen extends StatefulWidget {
//   const LiveLocationScreen({super.key});
//
//   @override
//   State<LiveLocationScreen> createState() => _LiveLocationScreenState();
// }
//
// class _LiveLocationScreenState extends State<LiveLocationScreen> {
//   GoogleMapController? _mapController;
//   LatLng? _currentLatLng;
//   String? _currentaddress;
//   bool _isLoading = true;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _loadLocation();
//   }
//
//   Future<void> _loadLocation() async {
//     try {
//       _currentLatLng = await LocationFunction.determinePosition();
//       _currentaddress = await LocationFunction.getAddressFromLatLng(
//         _currentLatLng!,
//       );
//     } catch (e) {
//       _currentaddress = e.toString();
//       print(e);
//     }
//     setState(() {
//       _isLoading = false;
//     });
//   }
//
//   void _onMapCreated(GoogleMapController controller) {
//     _mapController = controller;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _isLoading  || _currentLatLng==null
//           ? Center(child: CircularProgressIndicator())
//           : GoogleMap(
//               onMapCreated: _onMapCreated,
//               initialCameraPosition: CameraPosition(
//                 target: _currentLatLng!,
//                 zoom: 12,
//               ),
//             ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:one_month_project/location_map_screen/location_function.dart';

class LiveLocationScreen extends StatefulWidget {
  const LiveLocationScreen({super.key});

  @override
  State<LiveLocationScreen> createState() => _LiveLocationScreenState();
}

class _LiveLocationScreenState extends State<LiveLocationScreen> {
  GoogleMapController? _mapController;
  LatLng? _currentLatLng;
  String? _currentAddress;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    try {
      _currentLatLng = await LocationFunction.determinePosition();
      _currentAddress = await LocationFunction.getAddressFromLatLng(
        _currentLatLng!,
      );
    } catch (e) {
      _currentAddress = "⚠️ Error: $e";
      print("Location Error: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _currentLatLng == null
          ? Center(
        child: Text(
          _currentAddress ?? 'Location not found',
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      )
          : Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _currentLatLng!,
              zoom: 12,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  _currentAddress ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
