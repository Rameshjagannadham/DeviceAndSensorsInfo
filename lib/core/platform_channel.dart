import 'package:flutter/services.dart';

class PlatformChannel {
  static const MethodChannel _channel = MethodChannel('com.example.deviceinfo');

  Future<Map<String, dynamic>> getDeviceInfo() async {
    final result = await _channel.invokeMethod<Map>('getDeviceInfo');
    return Map<String, dynamic>.from(result ?? {});
  }

  Future<int> getBatteryLevel() async {
    final result = await _channel.invokeMethod<int>('getBatteryLevel');
    return result ?? -1;
  }

  static Future<void> toggleFlashlight(bool enable) async {
    await _channel.invokeMethod('toggleFlashlight', {'enable': enable});
  }

  static Future<Map<String, dynamic>> getGyroscopeData() async {
    final result = await _channel.invokeMethod<Map>('getGyroscopeData');
    return Map<String, dynamic>.from(result ?? {});
  }
}
