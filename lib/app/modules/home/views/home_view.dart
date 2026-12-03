import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:task_management_app/app/utils/widget/header.dart';
import 'package:task_management_app/app/utils/widget/sidebar.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen[700],
      body: Row(
        children: [
          Expanded(flex: 2, child: const SideBar()),
          Expanded(
            flex: 15,
            // ignore: avoid_unnecessary_containers
            child: Container(
              child: Column(
                children: [
                  header(),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(50),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.orange[50],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

