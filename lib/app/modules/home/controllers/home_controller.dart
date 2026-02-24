import 'package:get/get.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:background_service_example/app/service.dart';

class HomeController extends GetxController {
  final _service = FlutterBackgroundService();
  final _isServiceRunning = false.obs;

  bool get isServiceEnabled => _isServiceRunning.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    _isServiceRunning.value = await _service.isRunning();
  }

  void setAsForeground() {
    _service.invoke("setAsForeground");
  }

  void setAsBackground() {
    _service.invoke("setAsBackground");
  }

  Future<void> toggleService() async {
    var isRunning = await _service.isRunning();

    if (isRunning) {
      _stopService();
    } else {
      _startService();
    }
  }

  Future<void> _startService() async {
    await _service.configure(
      iosConfiguration: IosConfiguration(),
      androidConfiguration: AndroidConfiguration(
        // Esta linha conecta os isolates.
        onStart: onStart,
        // true -> Foreground
        // false -> Background
        isForegroundMode: true,
        autoStart: false,
        autoStartOnBoot: false,
      ),
    );

    await _service.startService();
    _isServiceRunning.value = true;
  }

  Future<void> _stopService() async {
    _service.invoke("stopService");
    _isServiceRunning.value = false;
  }
}
