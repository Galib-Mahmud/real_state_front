import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:realstate/app_bindings/app_bindings.dart';
import 'package:realstate/core/consts/endpoints.dart';
import 'package:realstate/core/network/api_client.dart';
import 'package:realstate/core/storage/app_storage.dart';
import 'package:realstate/routes/app_routes.dart';
import 'package:realstate/routes/routes_name.dart';
import 'core/permission/handle_permission.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.initStorage();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    requestLocationPermission();
    ApiClient(baseUrl: Endpoints.baseUrl);

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RoutesName.initial,
        getPages: AppRoutes.pages,
        initialBinding: AppBindings(),
      ),
    );
  }
}
