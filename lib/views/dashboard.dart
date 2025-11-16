import 'package:flutter/material.dart';
import 'package:food_admin/controllers/dashboard_controller.dart';
import 'package:get/get.dart';

import 'widgets/customers_section.dart';
import 'widgets/inventory_section.dart';
import 'widgets/orders_section.dart';
import 'widgets/product_section.dart';
import 'widgets/seles_section.dart';
import 'widgets/statistics_section.dart';

class DashboardScreen extends StatelessWidget {
  final controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFEBEE),
      body: GetBuilder<DashboardController>(
        builder: (controller) {
          return Row(
            children: [
              Obx(() => AnimatedContainer(
                width: controller.sidebarOpen.value ? 200 : 60,
                duration: Duration(microseconds: 300),
                color: Colors.red,
                child: _buildSideBar(),
              )),
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      _buildHeader(),
                      Expanded(
                        child: _buildContent(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
      ),
    );
  }

  Widget _buildSideBar(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx((){
          if(controller.sidebarOpen.value){
            return Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Main Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          }else{
            return SizedBox.shrink();
          }
        }),
        Obx(() => Column(
          children: List.generate(controller.sections.length, (index) => _buildSideBarItem(
            controller.sections[index].icon,
            controller.sections[index].title,
            index,
          )),
        )),
      ],
    );
  }

  Widget _buildSideBarItem(IconData icon, String title, int index){
    return GetBuilder<DashboardController>(
        builder:(controller){
      final isSelected = controller.currentSectionIndex.value == index;
      return GestureDetector(
        onTap: ()=> controller.changeSection(index),
        child: Container(
          color: Colors.red,
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.red,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      bottomLeft: Radius.circular(25),
                    )
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  child: Row(
                    children: [
                      Icon(icon, size: 20, color: isSelected ? Colors.red : Colors.white,),
                      if(controller.sidebarOpen.value)
                        SizedBox(width: 15,),
                      if(controller.sidebarOpen.value)
                        Text(
                          title,
                          style: TextStyle(
                            color: isSelected ? Colors.red : Colors.white,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildHeader(){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: ()=> controller.toggleSlider(),
            child: Icon(Icons.menu),
          ),
          SizedBox(width: 20),
          Text(
            "Welcome Back !!",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(Icons.logout, color: Colors.red, size: 30,),
        ],
      ),
    );
  }

   Widget _buildContent(){
    return Obx((){
      switch(controller.currentSectionIndex.value){
        case 0:
          return StatisticsSection();
        case 1:
          return ProductSection();
        case 2:
          return OrdersSection();
        case 3:
          return CustomersSection();
        case 4:
          return InventorySection();
        case 5:
          return SelesSection();
        default:
          return Center(child: Text("Data not found!!"),);
      }
    });
  }


}
