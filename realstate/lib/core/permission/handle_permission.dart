import 'package:permission_handler/permission_handler.dart';

Future<void> requestLocationPermission() async {
  var status = await Permission.locationWhenInUse.status;
  print('Initial: $status');

  if (status.isDenied) {
    final result = await Permission.locationWhenInUse.request();
    print('After request: $result');
  }

  if (status.isGranted) {
    print('✅ Permission granted');
  } else if (status.isPermanentlyDenied) {
    print('🚫 Permanently denied — opening settings');
    await openAppSettings();
  }
}
