import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../core/platform_channel.dart';

class SensorScreen extends StatefulWidget {
  const SensorScreen({super.key});

  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  bool _flashOn = false;
  bool _loadingGyro = false;
  Map<String, double>? _gyroData;

  Future<void> _toggleFlash() async {
    setState(() {
      _loadingGyro = true;
    });

    // Wait 1 seconds (simulate animation time)
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _flashOn = !_flashOn;
      _loadingGyro = false;
    });

    await PlatformChannel.toggleFlashlight(_flashOn);
  }

  Future<void> _fetchGyro() async {
    setState(() {
      _loadingGyro = true;
      _gyroData = null;
    });

    // Wait 1 seconds (simulate animation time)
    await Future.delayed(const Duration(seconds: 1));

    final data = await PlatformChannel.getGyroscopeData();

    setState(() {
      _loadingGyro = false;
      _gyroData = data.cast<String, double>();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sensor Info')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _flashOn ? Icons.flash_on : Icons.flash_off,
              size: 64,
              color: _flashOn ? Colors.amber : Colors.grey,
            ),
            ElevatedButton(
              onPressed: _toggleFlash,
              child: Text(_flashOn ? 'Turn Off Flash' : 'Turn On Flash'),
            ),
            const SizedBox(height: 24),

            // Gyroscope Section
            if (_loadingGyro)
              SizedBox(
                height: 150,
                child: Lottie.asset(
                  'assets/animations/loading.json',
                  repeat: true,
                ),
              )
            else
              ElevatedButton(
                onPressed: _fetchGyro,
                child: const Text('Read Gyroscope'),
              ),

            if (_gyroData != null)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Gyroscope:\nX: ${_gyroData!['x']?.toStringAsFixed(2)}\n"
                  "Y: ${_gyroData!['y']?.toStringAsFixed(2)}\n"
                  "Z: ${_gyroData!['z']?.toStringAsFixed(2)}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
