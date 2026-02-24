import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_background_service/flutter_background_service.dart';

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  if (kDebugMode) print("\n\n\n Service Started \n\n\n");

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });


  Timer.periodic(const Duration(seconds: 2), (timer) async {
    DateTime now = DateTime.now();

    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        service.setForegroundNotificationInfo(
          title: "My Service",
          content: "Updated at $now",
        );
      }
    }

    if (kDebugMode) print("Service Running: $now");
  });
}
