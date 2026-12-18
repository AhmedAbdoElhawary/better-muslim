package com.elhawary.bettermuslim

import android.app.Application
import android.os.StrictMode

// debug only: disk work on the main thread shows in logcat under StrictMode
class DebugApp : Application() {
    override fun onCreate() {
        super.onCreate()
        StrictMode.setThreadPolicy(
            StrictMode.ThreadPolicy.Builder()
                .detectDiskReads()
                .detectDiskWrites()
                .penaltyLog()
                .build(),
        )
    }
}
