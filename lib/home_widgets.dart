// 桌面 Widget：城市心情天氣、艾婭今日一句、收件匣
//
// App 只在使用者自己打卡時，把「城市代號＋Widget 金鑰＋語言＋翻譯好的文字」交給 Widget；
// Widget 不讀定位、不會打卡，每 30～60 分鐘自己向伺服器的 widget 端點讀一次資料。
// 精確位置只送到伺服器換城市代號，不存進 Widget。

import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:http/http.dart' as http;

import 'l10n/l10n.dart';

const String _widgetUrl = 'https://asia-southeast1-mood-whisper-f7de9.cloudfunctions.net/widget';
const String appGroupId = 'group.com.softchip.moodwhisper';

// 各平台的 Widget 名稱（iOS 是 WidgetKit kind，Android 是 AppWidgetProvider 類別）
const _iosKinds = ['CityMoodWidget', 'AiyaLineWidget', 'InboxWidget'];
const _androidProviders = ['CityMoodWidgetProvider', 'AiyaLineWidgetProvider', 'InboxWidgetProvider'];

class HomeWidgets {
  static bool _ready = false;

  static Future<void> _init() async {
    if (_ready) return;
    await HomeWidget.setAppGroupId(appGroupId);
    _ready = true;
  }

  /// 使用者打卡後呼叫：取得城市代號與金鑰，寫給 Widget 並請系統重畫
  static Future<void> onCheckIn(double lat, double lng) async {
    try {
      await _init();
      final token = await FirebaseAuth.instance.currentUser?.getIdToken();
      if (token == null) return;
      final res = await http.post(
        Uri.parse(_widgetUrl),
        headers: {'Content-Type': 'application/json', 'Accept-Language': currentLanguageTag, 'Authorization': 'Bearer $token'},
        body: jsonEncode({'action': 'register', 'lat': lat, 'lng': lng}),
      );
      if (res.statusCode != 200) return;
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      final key = body['key'] as String?;
      final city = body['city'] as String?;
      if (key != null) await HomeWidget.saveWidgetData<String>('key', key);
      if (city != null) await HomeWidget.saveWidgetData<String>('city', city);
      await _saveLabels();
      await _reloadAll();
    } catch (e) {
      debugPrint('home widget sync failed: $e');
    }
  }

  /// App 啟動時：語言可能換了，更新文字（不需要網路）
  static Future<void> refreshLabels() async {
    try {
      await _init();
      await _saveLabels();
      await _reloadAll();
    } catch (e) {
      debugPrint('home widget labels failed: $e');
    }
  }

  /// 帳號刪除或登出時：清掉 Widget 的資料
  static Future<void> clear() async {
    try {
      await _init();
      for (final k in ['key', 'city']) {
        await HomeWidget.saveWidgetData<String>(k, null);
      }
      await _reloadAll();
    } catch (_) {}
  }

  static Future<void> _saveLabels() async {
    final labels = {
      'lang': currentLanguageTag,
      'cityMoodTitle': tr.cityMoodTitle,
      'aiyaTitle': tr.widgetAiyaTitle,
      'inboxTitle': tr.widgetInboxTitle,
      'glimmers': tr.widgetGlimmers,
      'gifts': tr.giftSettingsTitle,
      'letters': tr.timeWhisperTitle,
      'inboxEmpty': tr.widgetInboxEmpty,
      'quiet': tr.widgetQuiet,
      'noCity': tr.widgetNoCity,
      'joy': tr.moodJoy,
      'sad': tr.moodSad,
      'angry': tr.moodAngry,
      'calm': tr.moodCalm,
      'passion': tr.moodPassion,
      'love': tr.moodLove,
      'other': tr.moodOther,
    };
    await HomeWidget.saveWidgetData<String>('labels', jsonEncode(labels));
    await HomeWidget.saveWidgetData<String>('lang', currentLanguageTag);
  }

  static Future<void> _reloadAll() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      for (final k in _iosKinds) {
        await HomeWidget.updateWidget(iOSName: k);
      }
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      for (final p in _androidProviders) {
        await HomeWidget.updateWidget(qualifiedAndroidName: 'com.softchip.moodwhisper.$p');
      }
    }
  }
}
