package com.softchip.moodwhisper

// 桌面 Widget：城市心情天氣、艾婭今日一句、收件匣
// 不讀定位、不打卡：App 在使用者自己打卡時寫入城市代號、金鑰與翻譯好的文字（home_widget 的 SharedPreferences），
// Widget 每 30 分鐘向伺服器 widget 端點讀一次資料。

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Color
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL

object WidgetFeed {
    private const val URL_FEED = "https://asia-southeast1-mood-whisper-f7de9.cloudfunctions.net/widget"
    private const val CACHE = "widget_feed_cache"

    val MOOD_COLORS = mapOf(
        "joy" to 0xFFFFD54A.toInt(), "sad" to 0xFF5AB8FF.toInt(), "angry" to 0xFFFF8A5C.toInt(),
        "calm" to 0xFF4DE3A0.toInt(), "passion" to 0xFFFF9F45.toInt(), "love" to 0xFFFF6BD6.toInt(),
        "other" to 0xFFA99CFF.toInt(),
    )

    fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)

    fun labels(context: Context): JSONObject =
        try { JSONObject(prefs(context).getString("labels", null) ?: "{}") } catch (e: Exception) { JSONObject() }

    fun cached(context: Context): JSONObject? =
        try { prefs(context).getString(CACHE, null)?.let { JSONObject(it) } } catch (e: Exception) { null }

    /** 向伺服器讀一次資料（在背景執行緒呼叫）；失敗時沿用上次的資料 */
    fun fetch(context: Context): JSONObject? {
        val p = prefs(context)
        val body = JSONObject()
            .put("action", "feed")
            .put("city", p.getString("city", null) ?: JSONObject.NULL)
            .put("key", p.getString("key", null) ?: JSONObject.NULL)
            .put("lang", p.getString("lang", null) ?: "en")
        return try {
            val conn = (URL(URL_FEED).openConnection() as HttpURLConnection).apply {
                requestMethod = "POST"
                connectTimeout = 10000
                readTimeout = 20000
                doOutput = true
                setRequestProperty("Content-Type", "application/json")
                setRequestProperty("Accept-Language", p.getString("lang", null) ?: "en")
            }
            conn.outputStream.use { it.write(body.toString().toByteArray()) }
            if (conn.responseCode != 200) return cached(context)
            val text = conn.inputStream.bufferedReader().use { it.readText() }
            val data = JSONObject(text).optJSONObject("data") ?: return cached(context)
            p.edit().putString(CACHE, data.toString()).apply()
            data
        } catch (e: Exception) {
            cached(context)
        }
    }

    fun openAppIntent(context: Context): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        return PendingIntent.getActivity(context, 0, intent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
    }
}

/** 三個 Widget 共用：背景讀資料，再交給各自的畫法 */
abstract class FeedWidgetProvider : AppWidgetProvider() {
    abstract fun render(context: Context, data: JSONObject?, labels: JSONObject): RemoteViews

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        // 先用快取立刻畫一次，再到背景更新
        draw(context, manager, ids, WidgetFeed.cached(context))
        val pending = goAsync()
        Thread {
            try {
                draw(context, manager, ids, WidgetFeed.fetch(context))
            } finally {
                pending.finish()
            }
        }.start()
    }

    private fun draw(context: Context, manager: AppWidgetManager, ids: IntArray, data: JSONObject?) {
        val labels = WidgetFeed.labels(context)
        for (id in ids) {
            val views = render(context, data, labels)
            views.setOnClickPendingIntent(R.id.widget_root, WidgetFeed.openAppIntent(context))
            manager.updateAppWidget(id, views)
        }
    }

    companion object {
        fun refreshAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            for (cls in listOf(CityMoodWidgetProvider::class.java, AiyaLineWidgetProvider::class.java, InboxWidgetProvider::class.java)) {
                val ids = manager.getAppWidgetIds(ComponentName(context, cls))
                if (ids.isNotEmpty()) context.sendBroadcast(Intent(context, cls).apply {
                    action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
                    putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
                })
            }
        }
    }
}

class CityMoodWidgetProvider : FeedWidgetProvider() {
    override fun render(context: Context, data: JSONObject?, labels: JSONObject): RemoteViews {
        val v = RemoteViews(context.packageName, R.layout.widget_city_mood)
        val city = data?.optJSONObject("city")
        val title = labels.optString("cityMoodTitle", "Mood Whisper")
        v.setTextViewText(R.id.widget_title, title)
        v.setTextViewText(R.id.widget_big, city?.optString("name") ?: "—")
        val rows = listOf(R.id.mood_row_1, R.id.mood_row_2, R.id.mood_row_3)
        val mood = data?.optJSONObject("mood")
        val moods = mood?.optJSONArray("moods")
        if (city == null || mood == null || mood.optBoolean("quiet", true) || moods == null || moods.length() == 0) {
            v.setTextViewText(R.id.widget_message, if (city == null) labels.optString("noCity") else labels.optString("quiet"))
            v.setViewVisibility(R.id.widget_message, View.VISIBLE)
            rows.forEach { v.setViewVisibility(it, View.GONE) }
            return v
        }
        v.setViewVisibility(R.id.widget_message, View.GONE)
        rows.forEachIndexed { i, rowId ->
            if (i < moods.length()) {
                val m = moods.getJSONObject(i)
                val key = m.optString("key", "other")
                v.setTextViewText(rowId, "● ${labels.optString(key, key)}  ${m.optInt("percent")}%")
                v.setTextColor(rowId, WidgetFeed.MOOD_COLORS[key] ?: Color.WHITE)
                v.setViewVisibility(rowId, View.VISIBLE)
            } else {
                v.setViewVisibility(rowId, View.GONE)
            }
        }
        return v
    }
}

class AiyaLineWidgetProvider : FeedWidgetProvider() {
    override fun render(context: Context, data: JSONObject?, labels: JSONObject): RemoteViews {
        val v = RemoteViews(context.packageName, R.layout.widget_aiya)
        v.setTextViewText(R.id.widget_title, labels.optString("aiyaTitle", "AIYA"))
        v.setTextViewText(R.id.widget_message, data?.optString("line")?.takeIf { it.isNotEmpty() } ?: "…")
        return v
    }
}

class InboxWidgetProvider : FeedWidgetProvider() {
    override fun render(context: Context, data: JSONObject?, labels: JSONObject): RemoteViews {
        val v = RemoteViews(context.packageName, R.layout.widget_inbox)
        v.setTextViewText(R.id.widget_title, labels.optString("inboxTitle", "Inbox"))
        val inbox = data?.optJSONObject("inbox")
        val total = inbox?.optInt("total") ?: 0
        v.setTextViewText(R.id.widget_big, total.toString())
        val rows = listOf(
            Triple(R.id.inbox_glimmers, "glimmers", inbox?.optInt("glimmers") ?: 0),
            Triple(R.id.inbox_gifts, "gifts", inbox?.optInt("gifts") ?: 0),
            Triple(R.id.inbox_letters, "letters", inbox?.optInt("letters") ?: 0),
        )
        if (total == 0) {
            v.setTextViewText(R.id.widget_message, labels.optString("inboxEmpty"))
            v.setViewVisibility(R.id.widget_message, View.VISIBLE)
            rows.forEach { v.setViewVisibility(it.first, View.GONE) }
            return v
        }
        v.setViewVisibility(R.id.widget_message, View.GONE)
        for ((id, key, n) in rows) {
            v.setTextViewText(id, "${labels.optString(key, key)}  $n")
            v.setViewVisibility(id, if (n > 0) View.VISIBLE else View.GONE)
        }
        return v
    }
}
