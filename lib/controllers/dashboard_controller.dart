import 'package:flutter/material.dart';
import 'package:food_admin/models/section_model.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {

  final RxInt currentSectionIndex = 0.obs;
  final RxBool sidebarOpen = true.obs;

  final RxList<SectionModel> sections = <SectionModel>[
    SectionModel(title: "Statistics", icon: Icons.show_chart),
    SectionModel(title: "Products", icon: Icons.shopping_bag),
    SectionModel(title: "Orders", icon: Icons.list_alt),
    SectionModel(title: "Customers", icon: Icons.people),
    SectionModel(title: "Inventory", icon: Icons.inventory),
    SectionModel(title: "Sales", icon: Icons.attach_money),
  ].obs;

  Future<List<Map<String, dynamic>>> fetchData() async{
    await Future.delayed(const Duration(seconds: 1));
    return List.generate(5, (index) => {
      'productName': "Product $index",
      'sales': '\$${(index + 1) * 1000}',
      'stock': '\${(index + 1) * 200} units',
      'category': 'Category $index',
      'dateAdded': '2024-10-1${index + 1}',
      'averageOrderValue': '\$${(index + 1) * 50}',
      'customerCount': (index + 1) * 100,
    });
  }

  void changeSection(int index){
    currentSectionIndex.value = index;
    currentSectionIndex.refresh();
    update();
  }

  void toggleSlider(){
    sidebarOpen.value = !sidebarOpen.value;
    sidebarOpen.refresh();
    update();
  }


}