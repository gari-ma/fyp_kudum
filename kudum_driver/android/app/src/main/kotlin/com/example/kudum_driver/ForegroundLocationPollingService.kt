package com.example.kudum_driver

import android.Manifest
import android.app.Activity
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Build
import android.os.IBinder
import android.os.Looper
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugins.LocationServicePigeon
import io.flutter.plugins.LocationServicePigeon.VoidResult

class ForegroundLocationPollingService : Service() {

    private lateinit var locationManager: LocationManager
    private lateinit var locationListener: LocationListener
    private val channelId = "location_service_channel"
    private var flutterEngine: FlutterEngine? = null

    override fun onCreate() {
        super.onCreate()

        // Retrieve the cached FlutterEngine
        flutterEngine = FlutterEngineCache.getInstance().get("flutter_engine_cache");

        createNotificationChannel()
        startForeground(1, getNotification())
        startLocationUpdates()
    }

    private fun getNotification(): Notification {
        val notificationIntent = Intent(this, MainActivity::class.java)
        val pendingIntent =
            PendingIntent.getActivity(this, 0, notificationIntent, PendingIntent.FLAG_MUTABLE)
        return NotificationCompat.Builder(this, channelId)
            .setContentTitle("Location Service")
            .setContentText("Tracking location...")
            .setSmallIcon(R.mipmap.ic_launcher) // Use your own icon
            .setContentIntent(pendingIntent)
            .build()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId,
                "Location Service",
                NotificationManager.IMPORTANCE_LOW
            )
            val manager = getSystemService(NotificationManager::class.java)
            manager.createNotificationChannel(channel)
        }
    }

    private fun startLocationUpdates() {
        // Use this method to get the LocationManager compatible with API 21+
        locationManager = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            getSystemService(LocationManager::class.java)
        } else {
            getSystemService(Context.LOCATION_SERVICE) as LocationManager
        }

        // Create the LocationListener
        locationListener = LocationListener { location ->
            // Send location updates as they come
            sendLocationUpdate(location.latitude, location.longitude)
        }

        val minTime: Long = 5000 // 5 seconds
        val minDistance: Float = 0f // No minimum distance

        // Check location permissions
        if (ActivityCompat.checkSelfPermission(
                this,
                Manifest.permission.ACCESS_FINE_LOCATION
            ) != PackageManager.PERMISSION_GRANTED && ActivityCompat.checkSelfPermission(
                this,
                Manifest.permission.ACCESS_COARSE_LOCATION
            ) != PackageManager.PERMISSION_GRANTED
        ) {
            // If permissions are not granted, do not proceed
            return
        }

        // Request last known location and send an immediate update if available
        val lastKnownLocation: Location? = locationManager.getLastKnownLocation(LocationManager.GPS_PROVIDER)
        lastKnownLocation?.let {
            // Send the last known location as the initial location
            sendLocationUpdate(it.latitude, it.longitude)
        }

        // Start listening for location updates
        locationManager.requestLocationUpdates(
            LocationManager.GPS_PROVIDER,
            minTime,
            minDistance,
            locationListener,
            Looper.getMainLooper()
        )
    }


    private fun sendLocationUpdate(latitude: Double, longitude: Double) {
        // Implement the Pigeon call to Flutter here
        val data = LocationServicePigeon.LocationData.Builder()
            .setLatitude(latitude)
            .setLongitude(longitude)
            .build()


        println(data)
        flutterEngine?.let {
            LocationServicePigeon.LocationUpdateListener(it.dartExecutor)
                .onLocationUpdate(data, object : VoidResult {
                    override fun success() {
                    }

                    override fun error(error: Throwable) {
                    }

                })
        }
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }

    override fun onDestroy() {
        super.onDestroy()
        locationManager.removeUpdates(locationListener)
    }

}
