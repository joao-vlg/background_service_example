import 'package:background_service_example/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Service App')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: controller.setAsForeground,
            child: const Text("Foreground Mode"),
          ),
          ElevatedButton(
            onPressed: controller.setAsBackground,
            child: const Text("Background Mode"),
          ),
          ElevatedButton(
            onPressed: controller.toggleService,
            child: toogleButton(),
          ),
        ],
      ),
    );
  }
  
  Widget toogleButton() {
    return Obx(() =>
      controller.isServiceEnabled
      ? Text("Stop Service")
      : Text("Start Service")
    );
  }
}
