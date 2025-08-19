package com.example.platform_space_vib_vol

import android.content.Context
import android.media.AudioManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL_VIBRATE = "vibrate_channel"
    private val CHANNEL_VOLUME = "com.example.volume/channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // --------------- Vibration ----------------
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_VIBRATE)
            .setMethodCallHandler { call, result ->
                if (call.method == "vibrate") {
                    vibratePhone()
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }

        // --------------- Volume ----------------
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_VOLUME)
            .setMethodCallHandler { call, result ->
                if (call.method == "getVolume") {
                    val audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager
                    val currentVolume = audioManager.getStreamVolume(AudioManager.STREAM_MUSIC)
                    result.success(currentVolume)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun vibratePhone() {
        val vibrator = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createOneShot(500, VibrationEffect.DEFAULT_AMPLITUDE))
        } else {
            @Suppress("DEPRECATION")
            vibrator.vibrate(500)
        }
    }
}
