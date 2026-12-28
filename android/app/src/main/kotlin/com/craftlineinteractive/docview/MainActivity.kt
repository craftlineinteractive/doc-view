package com.craftlineinteractive.docview

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream
import java.util.Locale
import java.util.concurrent.Executors
import java.util.zip.ZipFile

class MainActivity : FlutterActivity() {
    private val openWithChannelName = "com.craftlineinteractive.docview/open_with"
    private val fileManagerChannelName = "com.craftlineinteractive.docview/file_manager"
    private val widgetChannelName = "com.craftlineinteractive.docview/widgets"
    private val quickPanelChannelName = "com.craftlineinteractive.docview/quick_panel"
    private var initialFilePath: String? = null

    // Set by documents, widgets, the quick panel and reminders; no ad may follow them.
    private var openedByLink = false
    private val extraFilePaths = mutableListOf<String>()

    // Copies run here, one at a time, so a large file cannot freeze the screen.
    // Requests from Dart use the same queue and therefore see finished copies.
    private val copyExecutor = Executors.newSingleThreadExecutor()
    private var methodChannel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener { splashScreenView ->
                splashScreenView.remove()
            }
        }
        super.onCreate(savedInstanceState)
        // Coming back through the list of recent apps repeats the old request, for
        // which the permission to read the file is gone.
        val isRepeated = savedInstanceState != null ||
            (intent?.flags ?: 0) and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (!isRepeated) intent?.let {
            noteLink(it)
            handleIntent(it, isInitial = true)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        noteLink(intent)
        handleIntent(intent, isInitial = false)
    }

    private fun noteLink(intent: Intent) {
        if (intent.action != null && intent.action != Intent.ACTION_MAIN) openedByLink = true
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, openWithChannelName).apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "getInitialFile" -> {
                        copyExecutor.execute {
                            val path = initialFilePath
                            initialFilePath = null
                            runOnUiThread { result.success(path) }
                        }
                    }
                    "takeOpenedByLink" -> {
                        result.success(openedByLink)
                        openedByLink = false
                    }
                    "takeExtraFiles" -> {
                        copyExecutor.execute {
                            val paths = extraFilePaths.toList()
                            extraFilePaths.clear()
                            runOnUiThread { result.success(paths) }
                        }
                    }
                    "copyUri" -> {
                        val uriStr = call.argument<String>("uri")
                        if (uriStr != null) {
                            val uri = Uri.parse(uriStr)
                            copyExecutor.execute {
                                val path = copyUriToInternalStorage(uri)
                                runOnUiThread { result.success(path) }
                            }
                        } else {
                            result.error("INVALID_URI", "URI cannot be null", null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, fileManagerChannelName).setMethodCallHandler { call, result ->
            when (call.method) {
                "openSystemFileManager" -> result.success(openSystemFileManager())
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, widgetChannelName).setMethodCallHandler { call, result ->
            when (call.method) {
                "isPinSupported" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        val appWidgetManager = getSystemService(AppWidgetManager::class.java)
                        result.success(appWidgetManager?.isRequestPinAppWidgetSupported == true)
                    } else {
                        result.success(false)
                    }
                }
                "requestPinWidget" -> {
                    val widgetName = call.argument<String>("widget")
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        val appWidgetManager = getSystemService(AppWidgetManager::class.java)
                        if (appWidgetManager?.isRequestPinAppWidgetSupported == true) {
                            val provider = when (widgetName) {
                                "recent_files" -> ComponentName(this, RecentFilesWidgetReceiver::class.java)
                                "quick_tools" -> ComponentName(this, QuickToolsWidgetReceiver::class.java)
                                "hub" -> ComponentName(this, HubWidgetReceiver::class.java)
                                "continue_reading" -> ComponentName(this, ContinueReadingWidgetReceiver::class.java)
                                "bookmarks" -> ComponentName(this, BookmarksWidgetReceiver::class.java)
                                "search_bar" -> ComponentName(this, SearchBarWidgetReceiver::class.java)
                                else -> null
                            }
                            if (provider != null) {
                                val success = appWidgetManager.requestPinAppWidget(provider, null, null)
                                result.success(success)
                            } else {
                                result.error("INVALID_WIDGET", "Unknown widget name: $widgetName", null)
                            }
                        } else {
                            result.success(false)
                        }
                    } else {
                        result.success(false)
                    }
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, quickPanelChannelName).setMethodCallHandler { call, result ->
            when (call.method) {
                "show" -> result.success(
                    QuickPanelNotification.show(this, call.arguments<Map<String, String>>().orEmpty())
                )
                "hide" -> {
                    QuickPanelNotification.hide(this)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        copyExecutor.shutdown()
        super.onDestroy()
    }

    private fun openSystemFileManager(): Boolean {
        val downloadDocsUri = Uri.parse(
            "content://com.android.externalstorage.documents/document/primary%3ADownload"
        )
        val primaryIntent = Intent(Intent.ACTION_VIEW).apply {
            setDataAndType(downloadDocsUri, "vnd.android.document/directory")
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        try {
            if (primaryIntent.resolveActivity(packageManager) != null) {
                startActivity(primaryIntent)
                return true
            }
        } catch (_: Exception) {
            // Fall through to plain ACTION_VIEW without explicit MIME type
        }

        val uriOnlyIntent = Intent(Intent.ACTION_VIEW, downloadDocsUri).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        try {
            if (uriOnlyIntent.resolveActivity(packageManager) != null) {
                startActivity(uriOnlyIntent)
                return true
            }
        } catch (_: Exception) {
            // Fall through to ACTION_VIEW_DOWNLOADS
        }

        val downloadsIntent = Intent("android.intent.action.VIEW_DOWNLOADS").apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        try {
            if (downloadsIntent.resolveActivity(packageManager) != null) {
                startActivity(downloadsIntent)
                return true
            }
        } catch (_: Exception) {
            // No handler available; caller falls back to in-app Directories screen
        }
        return false
    }

    private fun handleIntent(intent: Intent, isInitial: Boolean) {
        val action = intent.action
        val uris: List<Uri> = when (action) {
            Intent.ACTION_VIEW -> listOfNotNull(intent.data)
            Intent.ACTION_SEND -> {
                val streamUri = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
                } else {
                    @Suppress("DEPRECATION")
                    intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM)
                }
                listOfNotNull(streamUri).ifEmpty { clipUris(intent) }
            }
            Intent.ACTION_SEND_MULTIPLE -> {
                val list = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    intent.getParcelableArrayListExtra(Intent.EXTRA_STREAM, Uri::class.java)
                } else {
                    @Suppress("DEPRECATION")
                    intent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM)
                }
                list.orEmpty().ifEmpty { clipUris(intent) }
            }
            else -> emptyList()
        }

        // Do not intercept or clear widget / deep link URIs
        if (uris.isEmpty() || uris.any { it.scheme == "docview" }) return

        // Prevent Flutter's deep linking engine from attempting to parse file:// or content:// as an app route
        intent.data = null
        val mimeType = intent.type
        // Tells the app right away, so it shows a loading page instead of Home
        // while a large file is still being copied.
        if (!isInitial) methodChannel?.invokeMethod("onFileOpening", null)
        copyExecutor.execute {
            val paths = uris.mapNotNull { copyUriToInternalStorage(it, mimeType) }
            // The first file is opened; the others are imported next to it.
            extraFilePaths.addAll(paths.drop(1))
            // An empty path means that the other app did not let us read the file.
            val first = paths.firstOrNull().orEmpty()
            if (isInitial) {
                initialFilePath = first
            } else {
                runOnUiThread { methodChannel?.invokeMethod("onFileReceived", first) }
            }
        }
    }

    private fun clipUris(intent: Intent): List<Uri> {
        val clip = intent.clipData ?: return emptyList()
        return (0 until clip.itemCount).mapNotNull { clip.getItemAt(it).uri }
    }

    private fun copyUriToInternalStorage(uri: Uri, intentType: String? = null): String? {
        return try {
            var fileName = queryFileName(uri) ?: "opened_file"
            fileName = fileName.replace("[/\\\\:*?\"<>|]".toRegex(), "_")

            // A folder per file keeps the real file name, which users see in the app.
            val tempDir = File(cacheDir, "opened_with/${System.nanoTime()}")
            tempDir.mkdirs()
            val copy = File(tempDir, "copy")

            val stream = if (uri.scheme == "file") {
                val f = File(uri.path ?: "")
                if (f.exists()) f.inputStream() else contentResolver.openInputStream(uri)
            } else {
                contentResolver.openInputStream(uri)
            }

            if (stream == null) return null
            stream.use { inputStream ->
                FileOutputStream(copy).use { outputStream ->
                    inputStream.copyTo(outputStream)
                }
            }

            // Chat and mail apps often send names without a usable ending, such as
            // "Invoice 1.2" or "document:4711". The viewer is chosen by the ending.
            if (fileName.substringAfterLast('.', "").lowercase(Locale.ROOT) !in knownExtensions) {
                val resolverType = try { contentResolver.getType(uri) } catch (_: Exception) { null }
                val extension = extensionForMimeType(resolverType)
                    ?: extensionForMimeType(intentType)
                    ?: extensionFromContent(copy)
                if (extension != null) fileName = "${fileName.trimEnd('.')}.$extension"
            }
            val targetFile = File(tempDir, fileName)
            if (copy.renameTo(targetFile)) targetFile.absolutePath else null
        } catch (e: Exception) {
            e.printStackTrace()
            null
        }
    }

    private val knownExtensions = setOf(
        "pdf", "doc", "docx", "docm", "odt", "rtf", "xls", "xlsx", "xlsm", "ods", "csv", "tsv",
        "ppt", "pptx", "pptm", "odp", "txt", "md", "log", "jpg", "jpeg", "png", "webp", "gif", "bmp"
    )

    private fun extensionForMimeType(mimeType: String?): String? = when (mimeType) {
        "application/pdf", "application/x-pdf" -> "pdf"
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document" -> "docx"
        "application/msword" -> "doc"
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" -> "xlsx"
        "application/vnd.ms-excel" -> "xls"
        "application/vnd.openxmlformats-officedocument.presentationml.presentation" -> "pptx"
        "application/vnd.ms-powerpoint" -> "ppt"
        "application/vnd.oasis.opendocument.text" -> "odt"
        "application/vnd.oasis.opendocument.spreadsheet" -> "ods"
        "application/vnd.oasis.opendocument.presentation" -> "odp"
        "text/plain" -> "txt"
        "text/csv", "text/comma-separated-values" -> "csv"
        "application/rtf", "text/rtf", "application/x-rtf" -> "rtf"
        "image/jpeg" -> "jpg"
        "image/png" -> "png"
        "image/webp" -> "webp"
        "image/gif" -> "gif"
        "image/bmp", "image/x-ms-bmp" -> "bmp"
        else -> null
    }

    /** Recognizes a document by its first bytes when neither name nor type helps. */
    private fun extensionFromContent(file: File): String? {
        val head = ByteArray(8)
        val length = file.inputStream().use { it.read(head) }
        if (length < 4) return null
        val text = String(head, 0, length, Charsets.ISO_8859_1)
        return when {
            text.startsWith("%PDF") -> "pdf"
            text.startsWith("{\\rtf") -> "rtf"
            text.startsWith("\u0089PNG") -> "png"
            text.startsWith("\u00FF\u00D8\u00FF") -> "jpg"
            text.startsWith("PK") -> try {
                ZipFile(file).use { zip ->
                    when {
                        zip.getEntry("word/document.xml") != null -> "docx"
                        zip.getEntry("xl/workbook.xml") != null -> "xlsx"
                        zip.getEntry("ppt/presentation.xml") != null -> "pptx"
                        else -> null
                    }
                }
            } catch (_: Exception) {
                null
            }
            else -> null
        }
    }

    private fun queryFileName(uri: Uri): String? {
        if (uri.scheme == "content") {
            try {
                contentResolver.query(uri, null, null, null, null)?.use { cursor ->
                    val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (nameIndex != -1 && cursor.moveToFirst()) {
                        val name = cursor.getString(nameIndex)
                        if (!name.isNullOrBlank()) return name
                    }
                }
            } catch (_: Exception) {
                // Ignore SecurityException or unsupported operation
            }
        }
        val lastSegment = uri.lastPathSegment
        return if (!lastSegment.isNullOrBlank()) lastSegment else null
    }
}

