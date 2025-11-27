import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax/iconsax.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/routes/routes_name.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;

  // ✅ Fixed given location (you can change this)
  final LatLng _givenLocation = const LatLng(23.8103, 90.4125);

  // ✅ Initialize properties as an empty list to avoid LateInitializationError
  List<Map<String, dynamic>> _properties = [];

  String? _selectedPropertyId;
  BitmapDescriptor? _unselectedMarker;
  BitmapDescriptor? _selectedMarker;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initMapData();
  }

  Future<void> _initMapData() async {
    await _loadCustomMarkers();
    _generateNearbyProperties();
    setState(() {
      _isLoading = false;
    });
  }

  Future<BitmapDescriptor> _getScaledMarker(
    String assetPath,
    double width,
  ) async {
    // Load raw image bytes
    final ByteData data = await rootBundle.load(assetPath);
    final Uint8List bytes = data.buffer.asUint8List();

    // Decode image to resize it
    final ui.Codec codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: width.toInt(),
    );
    final ui.FrameInfo frameInfo = await codec.getNextFrame();

    final ByteData? resized = await frameInfo.image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    return BitmapDescriptor.fromBytes(resized!.buffer.asUint8List());
  }

  Future<void> _loadCustomMarkers() async {
    if (Platform.isIOS) {
      // ✅ Manually scale markers for iOS
      _unselectedMarker = await _getScaledMarker(
        ImageConst.unselectedHome,
        300,
      ); // smaller
      _selectedMarker = await _getScaledMarker(ImageConst.selectedHome, 300);
    } else {
      // ✅ Normal Android behavior
      final imageConfig = const ImageConfiguration(size: Size(32, 32));
      _unselectedMarker = await BitmapDescriptor.fromAssetImage(
        imageConfig,
        ImageConst.unselectedHome,
      );
      _selectedMarker = await BitmapDescriptor.fromAssetImage(
        imageConfig,
        ImageConst.selectedHome,
      );
    }
  }

  // ✅ Generate properties near the given location
  void _generateNearbyProperties() {
    final baseLat = _givenLocation.latitude;
    final baseLng = _givenLocation.longitude;

    _properties = List.generate(6, (i) {
      final offsetLat = (i - 2) * 0.002; // ~200m spacing
      final offsetLng = (i % 3 - 1) * 0.002;
      return {
        'id': '$i',
        'position': LatLng(baseLat + offsetLat, baseLng + offsetLng),
        'title': 'Nearby Apartment #${i + 1}',
        'price': '€${650000 + i * 25000}',
        'image': 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      };
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  Set<Marker> _buildMarkers() {
    if (_selectedMarker == null || _unselectedMarker == null) {
      return {};
    }

    return _properties.map((property) {
      final bool isSelected = property['id'] == _selectedPropertyId;

      return Marker(
        markerId: MarkerId(property['id']),
        position: property['position'],
        icon: isSelected ? _selectedMarker! : _unselectedMarker!,
        onTap: () {
          setState(() {
            _selectedPropertyId = property['id'];
            _mapController?.animateCamera(
              CameraUpdate.newLatLngZoom(property['position'], 16),
            );
          });
        },
      );
    }).toSet();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Show loader while markers or properties are loading
    if (_isLoading || _selectedMarker == null || _unselectedMarker == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final selectedProperty = _properties.firstWhere(
      (p) => p['id'] == _selectedPropertyId,
      orElse: () => {},
    );

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            compassEnabled: false,
            trafficEnabled: true,
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _givenLocation,
              zoom: 14.5,
            ),
            markers: _buildMarkers(),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            onTap: (_) {
              setState(() => _selectedPropertyId = null);
            },
          ),

          if (_selectedPropertyId != null)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              bottom: 20.h,
              left: 20.w,
              right: 20.w,
              child: _propertyCard(selectedProperty),
            ),
        ],
      ),
    );
  }

  Widget _propertyCard(Map<String, dynamic> property) {
    return GestureDetector(
      onTap: () => Get.toNamed(RoutesName.propertyDetails),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.network(
                property['image'] ?? '',
                width: 65.w,
                height: 70.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 70.h,
                  width: 65.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(ImageConst.onboardingBg),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property['title'] ?? '',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    property['price'] ?? '',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(Icons.bed, size: 16.sp, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Text("3 Bedroom", style: TextStyle(fontSize: 12.sp)),
                      SizedBox(width: 10.w),
                      Icon(Icons.square_foot, size: 16.sp, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Text("60.5m²", style: TextStyle(fontSize: 12.sp)),
                      SizedBox(width: 10.w),
                      Icon(Iconsax.book, size: 16.sp, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Text("2 Floor", style: TextStyle(fontSize: 12.sp)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
