package com.craftlineinteractive.docview

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.net.Uri
import android.os.Bundle
import android.text.format.DateUtils
import android.text.format.Formatter
import android.util.TypedValue
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray
import org.json.JSONException

/** A document as WidgetDataStore saves it. It never holds the path of the file. */
class WidgetFile(val id: String, val name: String, val type: String, val modified: Long, val size: Long)

/** What all home screen widgets of the app have in common. */
abstract class DocWidgetReceiver : HomeWidgetProvider() {

    /** Builds the content for a widget of this size in portrait, or 0 when the size is unknown. */
    abstract fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int): RemoteViews

    /**
     * Name of a widget that belongs to Premium, or null for a free one. The app has the same
     * split in HomeWidgetKind.isPremium.
     */
    protected open val premiumTitle: Int? = null

    /** Draws the widget without any file names. A tap on it opens the Premium screen. */
    protected open fun lockedViews(context: Context, title: Int): RemoteViews =
        RemoteViews(context.packageName, R.layout.widget_locked).apply {
            setTextViewText(R.id.widget_title, context.getString(title))
            setOnClickPendingIntent(android.R.id.background, open(context, "docview://premium"))
        }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        // Not saved yet means that the app does not know, so nothing is locked.
        val lockedTitle = premiumTitle.takeIf { widgetData.getBoolean(PREMIUM_LOCKED, false) }
        appWidgetIds.forEach { id ->
            // In portrait a widget has its minimum width and its maximum height.
            val options = appWidgetManager.getAppWidgetOptions(id)
            val width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH)
            val height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT)
            val views = lockedTitle?.let { lockedViews(context, it) }
                ?: buildViews(context, widgetData, width, height)
            appWidgetManager.updateAppWidget(id, views)
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle
    ) {
        super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
        // A widget that was made taller has room for more documents.
        onUpdate(context, appWidgetManager, intArrayOf(appWidgetId), HomeWidgetPlugin.getData(context))
    }

    protected fun open(context: Context, uri: String): PendingIntent =
        HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse(uri))

    protected fun files(data: SharedPreferences, key: String): List<WidgetFile> {
        val json = data.getString(key, null) ?: return emptyList()
        return try {
            val items = JSONArray(json)
            (0 until items.length()).map { index ->
                val item = items.getJSONObject(index)
                WidgetFile(
                    id = item.optString("id"),
                    name = item.optString("name"),
                    type = item.optString("type"),
                    modified = item.optLong("modified"),
                    size = item.optLong("size")
                )
            }
        } catch (_: JSONException) {
            emptyList()
        }
    }

    /** Fills widget_file_list with as many [files] as fit next to [reservedDp] of other content. */
    protected fun bindFiles(
        context: Context,
        views: RemoteViews,
        files: List<WidgetFile>,
        emptyText: Int,
        heightDp: Int,
        reservedDp: Int,
        narrow: Boolean = false
    ) {
        val space = heightDp - reservedDp
        // Large text makes rows higher. At half width a name may take two lines.
        val fontScale = context.resources.configuration.fontScale
        val twoLines = !narrow || heightDp == 0 || space >= 2 * (6 + 44 * fontScale)
        val rowHeight = when {
            !narrow -> (34 * fontScale).coerceAtLeast(ROW_HEIGHT_DP.toFloat())
            twoLines -> 6 + 44 * fontScale
            else -> 6 + 28 * fontScale.coerceAtLeast(1f)
        }
        val rows = if (heightDp == 0) 2 else (space / rowHeight).toInt().coerceAtLeast(1)
        views.removeAllViews(R.id.widget_list)
        files.take(rows).forEach {
            val row = fileRow(context, it, narrow)
            if (!twoLines) row.setInt(R.id.file_name, "setMaxLines", 1)
            views.addView(R.id.widget_list, row)
        }
        views.setTextViewText(R.id.widget_empty_view, context.getString(emptyText))
        views.setViewVisibility(R.id.widget_empty_view, if (files.isEmpty()) View.VISIBLE else View.GONE)
    }

    private fun fileRow(context: Context, file: WidgetFile, narrow: Boolean): RemoteViews {
        val row = RemoteViews(
            context.packageName,
            if (narrow) R.layout.widget_file_row_narrow else R.layout.widget_file_row
        )
        val date = DateUtils.formatDateTime(
            context,
            file.modified,
            DateUtils.FORMAT_SHOW_DATE or DateUtils.FORMAT_ABBREV_MONTH
        )
        val info = if (file.size > 0 && !narrow) "$date  •  ${Formatter.formatShortFileSize(context, file.size)}" else date
        row.setTextViewText(R.id.file_type, file.type.take(4))
        row.setTextViewText(R.id.file_name, file.name)
        row.setTextViewText(R.id.file_info, info)
        row.setInt(R.id.file_badge, "setColorFilter", badgeColor(file.type))
        row.setOnClickPendingIntent(R.id.file_row, open(context, "docview://open?id=${file.id}"))
        return row
    }

    /** Fills the Recent files and Bookmarks widgets, which start at half width. */
    protected fun bindFileWidget(
        context: Context,
        views: RemoteViews,
        files: List<WidgetFile>,
        emptyText: Int,
        widthDp: Int,
        heightDp: Int
    ) {
        val narrow = widthDp < WIDE_FROM_DP
        // Set for both sizes: after resizing, Android reuses the views of the old size.
        val density = context.resources.displayMetrics.density
        val side = ((if (narrow) 12 else 16) * density).toInt()
        views.setViewPadding(
            android.R.id.background, side, (12 * density).toInt(), side, (8 * density).toInt()
        )
        views.setTextViewTextSize(
            R.id.widget_title, TypedValue.COMPLEX_UNIT_SP, if (narrow) 14f else 16f
        )
        views.setViewVisibility(R.id.tool_search, if (narrow) View.GONE else View.VISIBLE)
        views.setOnClickPendingIntent(R.id.widget_empty_view, open(context, "docview://home"))
        views.setOnClickPendingIntent(R.id.tool_search, open(context, "docview://search"))
        bindFiles(context, views, files, emptyText, heightDp, 58, narrow)
    }

    /** The colors that the app uses for each kind of document. */
    private fun badgeColor(type: String): Int = Color.parseColor(
        when (type) {
            "PDF" -> "#E02B2B"
            "DOC", "DOCX", "DOCM", "ODT", "RTF" -> "#1E5FD8"
            "XLS", "XLSX", "XLSM", "ODS", "CSV", "TSV" -> "#1E9E4F"
            "PPT", "PPTX", "PPTM", "ODP" -> "#F26B1D"
            "JPG", "JPEG", "PNG", "WEBP", "GIF", "BMP" -> "#E08600"
            else -> "#5B6B9A"
        }
    )

    protected fun bindTools(context: Context, views: RemoteViews) {
        views.setOnClickPendingIntent(R.id.tool_scan, open(context, "docview://tools/scan"))
        views.setOnClickPendingIntent(R.id.tool_image_to_pdf, open(context, "docview://tools/image-to-pdf"))
        views.setOnClickPendingIntent(R.id.tool_search, open(context, "docview://search"))
        views.setOnClickPendingIntent(R.id.tool_import, open(context, "docview://tools/import"))
    }

    companion object {
        const val RECENT_FILES = "recent_files_json"
        const val BOOKMARKS = "bookmarks_json"
        private const val PREMIUM_LOCKED = "premium_widgets_locked"
        private const val ROW_HEIGHT_DP = 46
        private const val WIDE_FROM_DP = 200
    }
}

class RecentFilesWidgetReceiver : DocWidgetReceiver() {
    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_recent_files).apply {
            setOnClickPendingIntent(R.id.widget_header, open(context, "docview://recent"))
            bindFileWidget(
                context, this, files(data, RECENT_FILES), R.string.widget_recent_files_empty, widthDp, heightDp
            )
        }
}

class BookmarksWidgetReceiver : DocWidgetReceiver() {
    override val premiumTitle = R.string.widget_bookmarks_title

    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_bookmarks).apply {
            setOnClickPendingIntent(R.id.widget_header, open(context, "docview://bookmarks"))
            bindFileWidget(
                context, this, files(data, BOOKMARKS), R.string.widget_bookmarks_empty, widthDp, heightDp
            )
        }
}

class QuickToolsWidgetReceiver : DocWidgetReceiver() {
    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_quick_tools).apply { bindTools(context, this) }
}

class SearchBarWidgetReceiver : DocWidgetReceiver() {
    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_search_bar).apply {
            setOnClickPendingIntent(R.id.search_pill, open(context, "docview://search"))
            setOnClickPendingIntent(R.id.search_scan, open(context, "docview://tools/scan"))
        }
}

/** The document that was opened last, one tap away. */
class ContinueReadingWidgetReceiver : DocWidgetReceiver() {
    override val premiumTitle = R.string.widget_continue_title

    override fun lockedViews(context: Context, title: Int) =
        super.lockedViews(context, title).apply {
            setInt(android.R.id.background, "setBackgroundResource", R.drawable.widget_continue_background)
            setTextColor(R.id.widget_title, Color.WHITE)
            setTextColor(R.id.widget_premium_text, Color.parseColor("#D9FFFFFF"))
        }

    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_continue_reading).apply {
            val file = files(data, RECENT_FILES).firstOrNull()
            setTextViewText(R.id.file_name, file?.name ?: context.getString(R.string.widget_continue_empty))
            setTextViewText(R.id.file_type, file?.type.orEmpty())
            setViewVisibility(R.id.file_type, if (file == null) View.GONE else View.VISIBLE)
            setOnClickPendingIntent(
                android.R.id.background,
                open(context, if (file == null) "docview://home" else "docview://open?id=${file.id}")
            )
        }
}

/** Search, tools and recent documents in one large widget. */
class HubWidgetReceiver : DocWidgetReceiver() {
    override val premiumTitle = R.string.widget_hub_title

    override fun buildViews(context: Context, data: SharedPreferences, widthDp: Int, heightDp: Int) =
        RemoteViews(context.packageName, R.layout.widget_hub).apply {
            setOnClickPendingIntent(R.id.search_pill, open(context, "docview://search"))
            setOnClickPendingIntent(R.id.widget_header, open(context, "docview://recent"))
            setOnClickPendingIntent(R.id.widget_empty_view, open(context, "docview://home"))
            bindTools(context, this)
            bindFiles(context, this, files(data, RECENT_FILES), R.string.widget_recent_files_empty, heightDp, 182)
        }
}
