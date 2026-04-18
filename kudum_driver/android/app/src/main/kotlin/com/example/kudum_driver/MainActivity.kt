package com.example.kudum_driver

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.widget.Toast
import androidx.core.app.ActivityCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugins.LocationServicePigeon

class MainActivity : FlutterActivity() {

    private val LOCATION_PERMISSION_REQUEST_CODE = 1001


    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Cache the FlutterEngine to be used by Service
        FlutterEngineCache.getInstance().put("flutter_engine_cache", flutterEngine);

        LocationServicePigeon.LocationService.setUp(flutterEngine.dartExecutor.binaryMessenger,
            object : LocationServicePigeon.LocationService {
                override fun startLocationUpdates(rideId: String) {
                    // Check if location permissions are granted
                    if (ActivityCompat.checkSelfPermission(
                            this@MainActivity,
                            Manifest.permission.ACCESS_FINE_LOCATION
                        ) == PackageManager.PERMISSION_GRANTED &&
                        ActivityCompat.checkSelfPermission(
                            this@MainActivity,
                            Manifest.permission.ACCESS_COARSE_LOCATION
                        ) == PackageManager.PERMISSION_GRANTED
                    ) {
                        // Permissions are granted, start the service
                        startLocationService(rideId)
                    } else {
                        // Request location permissions if not granted
                        requestLocationPermissions()
                    }
                }

                override fun stopLocationUpdates() {

                    // Stop the foreground service
                    val serviceIntent =
                        Intent(this@MainActivity, ForegroundLocationPollingService::class.java)
                    stopService(serviceIntent)
                }

            }
        )
    }

    private fun startLocationService(rideId: String) {
        // Start the foreground service to track location
        val serviceIntent = Intent(this, ForegroundLocationPollingService::class.java)
        serviceIntent.putExtra("rideId", rideId)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(serviceIntent)
        } else {
            startService(serviceIntent)
        }
    }

    private fun requestLocationPermissions() {
        ActivityCompat.requestPermissions(
            this,
            arrayOf(
                Manifest.permission.ACCESS_FINE_LOCATION,
                Manifest.permission.ACCESS_COARSE_LOCATION
            ),
            LOCATION_PERMISSION_REQUEST_CODE
        )
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == LOCATION_PERMISSION_REQUEST_CODE) {
            if (grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                // Permissions granted, start the location service
                val rideId = "example_ride_id" // Replace with the actual rideId from your logic
                startLocationService(rideId)
            } else {
                // Permission denied, show a message
                Toast.makeText(
                    this,
                    "Location permission is required to track rides.",
                    Toast.LENGTH_SHORT
                ).show()
            }
        }
    }
}
