import 'package:deviceinfosensor/features/device_info/presentation/bloc/device_info_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DeviceInfoCubit()..fetchDeviceInfo(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Device Dashboard')),
        body: BlocBuilder<DeviceInfoCubit, DeviceInfoState>(
          builder: (context, state) {
            return Center(
              child: Column(
                children: [
                  _buildStateWidget(context, state),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<DeviceInfoCubit>().fetchDeviceInfo(),
                    child: const Text("Fetch Device Info"),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/sensors'),
                    child: const Text('Go to Sensors'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStateWidget(BuildContext context, DeviceInfoState state) {
    if (state is DeviceInfoLoading) {
      return Center(child: Lottie.asset('assets/animations/loading.json'));
    } else if (state is DeviceInfoLoaded) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Battery: ${state.batteryLevel}%"),
          Text("Device: ${state.deviceName}"),
          Text("OS: ${state.osVersion}"),
        ],
      );
    } else if (state is DeviceInfoError) {
      return Text('Error: ${state.message}');
    }
    return ElevatedButton(
      onPressed: () => context.read<DeviceInfoCubit>().fetchDeviceInfo(),
      child: const Text("Fetch Device Info"),
    );
  }
}
