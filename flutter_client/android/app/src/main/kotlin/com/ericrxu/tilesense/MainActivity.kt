package com.ericrxu.tilesense

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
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
