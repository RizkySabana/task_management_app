import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:task_management_app/app/utils/style/AppColors.dart';
import 'package:task_management_app/app/utils/widget/header.dart';
import 'package:task_management_app/app/utils/widget/sidebar.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  final GlobalKey<ScaffoldState> _drawerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _drawerKey,
      drawer: const SideBar(),
      backgroundColor: Appcolors.primaryBg,
      body: Row(
        children: [
          !context.isPhone
              ? Expanded(flex: 2, child: const SideBar())
              : const SizedBox(),
          Expanded(
            flex: 15,
            // ignore: avoid_unnecessary_containers
            child: Container(
              child: Column(
                children: [
                  !context.isPhone
                      ? header()
                      : Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  _drawerKey.currentState!.openDrawer();
                                },
                                icon: Icon(
                                  Icons.menu,
                                  color: Appcolors.primaryText,
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Task Management",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Appcolors.primaryText,
                                    ),
                                  ),
                                  Text(
                                    "Manage Task made with friends",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Appcolors.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              const Icon(
                                Ionicons.notifications,
                                color: Appcolors.primaryText,
                                size: 30,
                              ),
                              SizedBox(width: 15),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: CircleAvatar(
                                  backgroundColor: Colors.amber,
                                  radius: 25,
                                  foregroundImage: NetworkImage(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqOsXsZxqa33RSUxLFai3SQr6DsxwqDJl6nZnPeaCNnw&s=10',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  //content / isi page / screen
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(50),
                      margin: !context.isPhone
                          ? const EdgeInsets.all(10)
                          : const EdgeInsets.all(0),
                      decoration: BoxDecoration(
                        borderRadius: !context.isPhone
                            ? BorderRadius.circular(50)
                            : BorderRadius.circular(20),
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
