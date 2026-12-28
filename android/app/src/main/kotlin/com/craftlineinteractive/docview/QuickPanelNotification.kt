package com.craftlineinteractive.docview

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.net.Uri
import android.os.Build
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent

/**
 * The panel in the notification drawer: Home, Recent, Bookmarks, Scan and Search in one row.
 * Android itself writes the app name above it.
 */
object QuickPanelNotification {
    private const val NOTIFICATION_ID = 1001

    // Channel of earlier versions, so that a choice made in the system settings stays valid.
    private const val CHANNEL_ID = "docview_quick_access"

    private class Button(val key: String, val view: Int, val label: Int, val uri: String)

    private val buttons = listOf(
        Button("home", R.id.panel_home, R.id.panel_home_label, "docview://home"),
        Button("recent", R.id.panel_recent, R.id.panel_recent_label, "docview://recent"),
        Button("bookmarks", R.id.panel_bookmarks, R.id.panel_bookmarks_label, "docview://bookmarks"),
        Button("scan", R.id.panel_scan, R.id.panel_scan_label, "docview://tools/scan"),
        Button("search", R.id.panel_search, R.id.panel_search_label, "docview://search")
    )

    /** Shows the panel, or returns false when notifications are turned off. */
    fun show(context: Context, labels: Map<String, String>): Boolean {
        val manager = context.getSystemService(NotificationManager::class.java)
        if (!manager.areNotificationsEnabled()) return false

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                labels["channel"] ?: "Quick access",
                NotificationManager.IMPORTANCE_LOW
            )
            channel.setShowBadge(false)
            manager.createNotificationChannel(channel)
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context).setPriority(Notification.PRIORITY_LOW)
        }

        val notification = builder
            .setSmallIcon(R.drawable.ic_stat_docview)
            .setColor(context.getColor(R.color.panel_icon))
            .setContentIntent(open(context, "docview://home"))
            .setCustomContentView(panel(context, labels))
            .setCustomBigContentView(panel(context, labels))
            .setStyle(Notification.DecoratedCustomViewStyle())
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .build()
        manager.notify(NOTIFICATION_ID, notification)
        return true
    }

    fun hide(context: Context) {
        context.getSystemService(NotificationManager::class.java).cancel(NOTIFICATION_ID)
    }

    private fun panel(context: Context, labels: Map<String, String>) =
        RemoteViews(context.packageName, R.layout.notification_quick_panel).apply {
            buttons.forEach { button ->
                val label = labels[button.key].orEmpty()
                setTextViewText(button.label, label)
                setContentDescription(button.view, label)
                setOnClickPendingIntent(button.view, open(context, button.uri))
            }
        }

    private fun open(context: Context, uri: String) =
        HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse(uri))
}
