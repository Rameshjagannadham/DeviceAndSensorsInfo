import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/device_info/presentation/bloc/device_info_bloc.dart';
import 'features/device_info/presentation/dashboard_screen.dart';
import 'features/sensor/presentation/sensor_screen.dart';

void main() {
  runApp(const DeviceInfoApp());
}

class DeviceInfoApp extends StatelessWidget {
  const DeviceInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Provide DeviceInfoCubit globally so it's accessible
        BlocProvider(create: (_) => DeviceInfoCubit()),
      ],
      child: MaterialApp(
        title: 'Device Info & Sensor App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const DashboardScreen(),
          '/sensors': (context) => const SensorScreen(),
        },
      ),
    );
  }
}
