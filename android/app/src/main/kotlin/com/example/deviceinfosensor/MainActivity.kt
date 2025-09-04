package com.example.deviceinfosensor

import android.os.Build
import android.os.BatteryManager
import android.content.Context
import android.hardware.camera2.CameraManager
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.deviceinfo"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getDeviceInfo" -> {
                    result.success(
                        mapOf(
                            "deviceName" to Build.MODEL,
                            "osVersion" to Build.VERSION.RELEASE
                        )
                    )
                }

                "getBatteryLevel" -> {
                    val bm = getSystemService(Context.BATTERY_SERVICE) as BatteryManager
                    val battery = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
                    result.success(battery)
                }

                "toggleFlashlight" -> {
                    val enable = call.argument<Boolean>("enable") ?: false
                    val cameraManager = getSystemService(Context.CAMERA_SERVICE) as CameraManager
                    val cameraId = cameraManager.cameraIdList[0]
                    cameraManager.setTorchMode(cameraId, enable)
                    result.success(null)
                }
                // Inside setMethodCallHandler
                "getGyroscopeData" -> {
                    val sensorManager =
                        getSystemService(Context.SENSOR_SERVICE) as android.hardware.SensorManager
                    val gyroscope =
                        sensorManager.getDefaultSensor(android.hardware.Sensor.TYPE_GYROSCOPE)

                    if (gyroscope == null) {
                        result.error("NO_GYRO", "Gyroscope not available", null)
                    } else {
                        val sensorEventListener = object : android.hardware.SensorEventListener {
                            override fun onSensorChanged(event: android.hardware.SensorEvent) {
                                val x = event.values[0].toDouble()
                                val y = event.values[1].toDouble()
                                val z = event.values[2].toDouble()

                                // Send data back once
                                result.success(mapOf("x" to x, "y" to y, "z" to z))

                                // Unregister listener to avoid continuous updates
                                sensorManager.unregisterListener(this)
                            }

                            override fun onAccuracyChanged(
                                sensor: android.hardware.Sensor?,
                                accuracy: Int
                            ) {
                            }
                        }

                        sensorManager.registerListener(
                            sensorEventListener, gyroscope,
                            android.hardware.SensorManager.SENSOR_DELAY_UI
                        )
                    }
                }

                else -> result.notImplemented()
            }
        }
    }
}
