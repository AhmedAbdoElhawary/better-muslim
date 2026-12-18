package com.elhawary.bettermuslim.surfaces

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

// contracts/surfaces-channel.md. a plugin, so the background engines reach the surfaces too
class PrayerSurfacesPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler {
    private lateinit var context: Context
    private lateinit var methods: MethodChannel
    private val main = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        methods = MethodChannel(binding.binaryMessenger, "better_muslim/surfaces")
        methods.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        methods.setMethodCallHandler(null)
    }

    // the same file and pictures as the alarms, so off the main thread too. flutter takes the answer
    // only on the main thread
    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        SurfaceThread.run {
            try {
                when (call.method) {
                    "update" -> {
                        if (SurfaceData.update(context, call.argument<String>("json")!!, call.argument<Boolean>("force") ?: false)) {
                            PrayerWidget.refresh(context)
                        }
                        CountdownNotification.sync(context)
                        SurfaceTicks.arm(context)
                        main.post { result.success(null) }
                    }
                    "status" -> {
                        val status = mapOf(
                            "nextReminder" to SurfaceData.load(context)?.nextStart(System.currentTimeMillis()),
                            "importance" to CountdownNotification.importance(context),
                            "autoTime" to (Settings.Global.getInt(context.contentResolver, Settings.Global.AUTO_TIME, 1) == 1),
                        )
                        main.post { result.success(status) }
                    }
                    else -> main.post { result.notImplemented() }
                }
            } catch (error: Exception) {
                // only the class name, a message can hold the path
                main.post { result.error("surfaces_failed", error.javaClass.simpleName, null) }
            }
        }
    }
}
