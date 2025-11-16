import 'package:flutter/material.dart';
import 'package:food_admin/controllers/dashboard_controller.dart';
import 'package:get/get.dart';
import 'views/dashboard.dart';

Future<void> main()async {
  Get.put(DashboardController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Admin Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: DashboardScreen(),
    );
  }
}
