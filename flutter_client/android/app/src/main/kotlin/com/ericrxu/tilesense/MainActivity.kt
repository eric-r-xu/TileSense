package com.ericrxu.tilesense

import android.content.pm.ActivityInfo
import android.os.Bundle
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // Draw behind the system bars on every API level, as Android 15+ does
        // by default. The Flutter UI keeps its content inside SafeArea.
        WindowCompat.setDecorFitsSystemWindows(window, false)
        // Landscape-only on phones. Large screens (>= 600dp) are left
        // unrestricted, as Google Play asks; the rotate prompt covers portrait.
        if (resources.configuration.smallestScreenWidthDp < 600) {
            requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        }
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val prefs = getSharedPreferences("table_view", MODE_PRIVATE)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "tilesense/table_view")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getOrientation" -> result.success(prefs.getBoolean("faceOpponentTiles", false))
                    "setOrientation" -> {
                        val enabled = call.arguments as? Boolean
                        if (enabled == null) {
                            result.error("invalid_value", "Expected a boolean", null)
                        } else {
                            prefs.edit().putBoolean("faceOpponentTiles", enabled).apply()
                            result.success(null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
