import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:task_management_app/app/routes/app_pages.dart';

class header extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height * 0.1,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 40,
          right: 40,
          top: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Task Management",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.brown,
                  ),
                ),
                Text(
                  "Manage Task made with friends",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.brown,
                  ),
                ),
              ],
            ),
            const Spacer(flex: 1),
            Expanded(
              flex: 1,
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.orange[50],
                  contentPadding: EdgeInsets.only(
                    left: 40,
                    right: 10,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.brown),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.brown,
                  ),
                  hintText: 'Search',
                ),
              ),
            ),
            const SizedBox(width: 20),
            const Icon(
              Ionicons.notifications,
              color: Colors.brown,
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: () {
                Get.defaultDialog(
                  title: 'Sign Out',
                  content: Text(
                    'Are you sure you want to sign out?',
                  ),
                  cancel: ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Text('Cancel'),
                  ),
                  confirm: ElevatedButton(
                    onPressed: () => Get.toNamed(Routes.LOGIN),
                    child: Text('Sign Out'),
                  ),
                );
              },
              child: Row(
                children: [
                  const Text(
                    'Sign Out',
                    style: TextStyle(color: Colors.brown),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Ionicons.logOutOutline,
                    color: Colors.brown,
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
