package com.elhawary.bettermuslim.surfaces

import android.content.BroadcastReceiver
import java.util.concurrent.Executors

// the fonts, surfaces.json and the pictures took long enough on a cold phone's main thread to ANR.
// one thread, so two redraws never paint at once
object SurfaceThread {
    private val thread = Executors.newSingleThreadExecutor()

    fun run(work: () -> Unit) = thread.execute(work)

    // the broadcast stays open until the work is done, so android doesn't kill the process under it
    fun run(receiver: BroadcastReceiver, work: () -> Unit) {
        val pending = receiver.goAsync()
        thread.execute {
            try {
                work()
            } finally {
                pending.finish()
            }
        }
    }
}
