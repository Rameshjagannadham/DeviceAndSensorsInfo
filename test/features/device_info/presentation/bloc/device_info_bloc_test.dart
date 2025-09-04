import 'package:deviceinfosensor/core/platform_channel.dart';
import 'package:deviceinfosensor/features/device_info/presentation/bloc/device_info_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPlatformChannel extends Mock implements PlatformChannel {}

void main() {
  group('DeviceInfoCubit', () {
    late DeviceInfoCubit cubit;
    late MockPlatformChannel mockPlatform;

    setUp(() {
      mockPlatform = MockPlatformChannel();
      cubit = DeviceInfoCubit(platformChannel: mockPlatform);
    });

    tearDown(() {
      cubit.close();
    });

    // testcases for DeviceInfoCubit in device_info_bloc.dart
    test(
      'emits [loading, loaded] when fetching device info succeeds',
      () async {
        when(() => mockPlatform.getBatteryLevel()).thenAnswer((_) async => 80);
        when(() => mockPlatform.getDeviceInfo()).thenAnswer(
          (_) async => <String, dynamic>{
            "deviceName": "Pixel 7",
            "osVersion": "Android 14",
          },
        );

        expectLater(
          cubit.stream,
          emitsInOrder([isA<DeviceInfoLoading>(), isA<DeviceInfoLoaded>()]),
        );

        await cubit.fetchDeviceInfo();
      },
    );

    test('emits [loading, error] when fetching device info throws', () async {
      when(
        () => mockPlatform.getBatteryLevel(),
      ).thenThrow(Exception("Battery not available"));

      expectLater(
        cubit.stream,
        emitsInOrder([isA<DeviceInfoLoading>(), isA<DeviceInfoError>()]),
      );

      await cubit.fetchDeviceInfo();
    });
  });
}

extension on Future<Map<String, dynamic>> {
  operator [](String other) {}
}
