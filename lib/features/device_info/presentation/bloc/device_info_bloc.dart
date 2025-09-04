import 'package:deviceinfosensor/core/platform_channel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class DeviceInfoState {}

class DeviceInfoInitial extends DeviceInfoState {}

class DeviceInfoLoading extends DeviceInfoState {}

class DeviceInfoLoaded extends DeviceInfoState {
  final int batteryLevel;
  final String deviceName;
  final String osVersion;

  DeviceInfoLoaded({
    required this.batteryLevel,
    required this.deviceName,
    required this.osVersion,
  });
}

class DeviceInfoError extends DeviceInfoState {
  final String message;
  DeviceInfoError(this.message);
}

/// --- CUBIT ---
class DeviceInfoCubit extends Cubit<DeviceInfoState> {
  final PlatformChannel platformChannel;

  DeviceInfoCubit({PlatformChannel? platformChannel})
    : platformChannel = platformChannel ?? PlatformChannel(),
      super(DeviceInfoInitial());

  Future<void> fetchDeviceInfo() async {
    try {
      emit(DeviceInfoLoading());

      final battery = await platformChannel.getBatteryLevel();
      final name = await platformChannel.getDeviceInfo()['deviceName'];
      final os = await platformChannel.getDeviceInfo()['osVersion'];

      emit(
        DeviceInfoLoaded(
          batteryLevel: battery,
          deviceName: name,
          osVersion: os,
        ),
      );
    } catch (e) {
      emit(DeviceInfoError(e.toString()));
    }
  }
}

extension on Future<Map<String, dynamic>> {
  Future<dynamic> operator [](String other) async {
    final map = await this;
    return map[other];
  }
}
