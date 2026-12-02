import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_th.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('pt'),
    Locale('th'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ];

  /// No description provided for @checkInEnter.
  ///
  /// In zh, this message translates to:
  /// **'在這裡打卡，走進城市'**
  String get checkInEnter;

  /// No description provided for @checkInNote.
  ///
  /// In zh, this message translates to:
  /// **'按下後，附近的人會看到你此刻的心情與大概的位置。每次進入都要自己打卡。'**
  String get checkInNote;

  /// No description provided for @checkInTitle.
  ///
  /// In zh, this message translates to:
  /// **'打卡，走進城市'**
  String get checkInTitle;

  /// No description provided for @checkInBody.
  ///
  /// In zh, this message translates to:
  /// **'打卡後，附近的人才看得到你此刻的心情與大概的位置，你也會看到他們。別人看到的是你打卡的地方，不會跟著你移動。每次打開 App 都要自己打卡，不會自動打卡。離開或切到其他 App，打卡就會結束。'**
  String get checkInBody;

  /// No description provided for @checkInButton.
  ///
  /// In zh, this message translates to:
  /// **'在這裡打卡'**
  String get checkInButton;

  /// No description provided for @checkInAgain.
  ///
  /// In zh, this message translates to:
  /// **'你離開打卡的地方了 · 在這裡重新打卡'**
  String get checkInAgain;

  /// No description provided for @checkOutButton.
  ///
  /// In zh, this message translates to:
  /// **'打卡中 · 結束打卡'**
  String get checkOutButton;

  /// No description provided for @checkedOutToast.
  ///
  /// In zh, this message translates to:
  /// **'已結束打卡，你已經從地圖上消失。'**
  String get checkedOutToast;

  /// No description provided for @appName.
  ///
  /// In zh, this message translates to:
  /// **'城市低語'**
  String get appName;

  /// No description provided for @moodJoy.
  ///
  /// In zh, this message translates to:
  /// **'開心'**
  String get moodJoy;

  /// No description provided for @moodSad.
  ///
  /// In zh, this message translates to:
  /// **'難過'**
  String get moodSad;

  /// No description provided for @moodAngry.
  ///
  /// In zh, this message translates to:
  /// **'生氣'**
  String get moodAngry;

  /// No description provided for @moodCalm.
  ///
  /// In zh, this message translates to:
  /// **'平靜'**
  String get moodCalm;

  /// No description provided for @moodPassion.
  ///
  /// In zh, this message translates to:
  /// **'熱情'**
  String get moodPassion;

  /// No description provided for @moodLove.
  ///
  /// In zh, this message translates to:
  /// **'愛'**
  String get moodLove;

  /// No description provided for @moodOther.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get moodOther;

  /// No description provided for @gatheringEnded.
  ///
  /// In zh, this message translates to:
  /// **'{emoji} {name} 已結束'**
  String gatheringEnded(String emoji, String name);

  /// No description provided for @handedOffStillJoined.
  ///
  /// In zh, this message translates to:
  /// **'你已把 {emoji} {name} 交棒，現在是參加者。'**
  String handedOffStillJoined(String emoji, String name);

  /// No description provided for @handedOffNicknameFull.
  ///
  /// In zh, this message translates to:
  /// **'你已交棒。稱呼已滿 10 個字，請自己把 {emoji} 加進稱呼，才能繼續收到公告。'**
  String handedOffNicknameFull(String emoji);

  /// No description provided for @handedOffEmojiAdded.
  ///
  /// In zh, this message translates to:
  /// **'你已交棒，稱呼補上了 {emoji}，你現在是參加者。'**
  String handedOffEmojiAdded(String emoji);

  /// No description provided for @gotIt.
  ///
  /// In zh, this message translates to:
  /// **'我知道了'**
  String get gotIt;

  /// No description provided for @blockedToast.
  ///
  /// In zh, this message translates to:
  /// **'已將此人沒入黑暗。'**
  String get blockedToast;

  /// No description provided for @unblockedToast.
  ///
  /// In zh, this message translates to:
  /// **'已解除封鎖，城市再次產生交集。'**
  String get unblockedToast;

  /// No description provided for @notificationToast.
  ///
  /// In zh, this message translates to:
  /// **'{title}：{body}'**
  String notificationToast(String title, String body);

  /// No description provided for @locationServiceOffTitle.
  ///
  /// In zh, this message translates to:
  /// **'請開啟定位服務'**
  String get locationServiceOffTitle;

  /// No description provided for @locationServiceOffBody.
  ///
  /// In zh, this message translates to:
  /// **'城市低語需要知道你在城市的哪個角落，才能讓附近的人看見你的心情。請到手機的「設定」開啟「定位服務」。'**
  String get locationServiceOffBody;

  /// No description provided for @locationReducedTitle.
  ///
  /// In zh, this message translates to:
  /// **'請開啟「精確位置」'**
  String get locationReducedTitle;

  /// No description provided for @locationReducedBodyIos.
  ///
  /// In zh, this message translates to:
  /// **'你目前只分享了大概的位置，雷達無法判斷誰在你附近。請到「設定」›「城市低語」›「位置」，打開「精確位置」。'**
  String get locationReducedBodyIos;

  /// No description provided for @locationReducedBodyAndroid.
  ///
  /// In zh, this message translates to:
  /// **'你目前只分享了大概的位置，雷達無法判斷誰在你附近。請在位置權限中選擇「精確」。'**
  String get locationReducedBodyAndroid;

  /// No description provided for @locationNoFixTitle.
  ///
  /// In zh, this message translates to:
  /// **'暫時抓不到你的位置'**
  String get locationNoFixTitle;

  /// No description provided for @locationNoFixBody.
  ///
  /// In zh, this message translates to:
  /// **'可能在室內或訊號較弱。請到窗邊或戶外、開啟 Wi-Fi 後再試一次。'**
  String get locationNoFixBody;

  /// No description provided for @locationNeededTitle.
  ///
  /// In zh, this message translates to:
  /// **'需要使用你的位置'**
  String get locationNeededTitle;

  /// No description provided for @locationNeededBody.
  ///
  /// In zh, this message translates to:
  /// **'城市低語只在你使用 App 時取得位置，用來顯示附近 5 公里內的心情；雷達上只顯示大概的距離，不會顯示地址。\n請在設定中允許「使用 App 期間」取用位置，並開啟「精確位置」。'**
  String get locationNeededBody;

  /// No description provided for @locationSimulatorHint.
  ///
  /// In zh, this message translates to:
  /// **'（開發提示：模擬器請在 Features › Location 選一個位置）'**
  String get locationSimulatorHint;

  /// No description provided for @openSettings.
  ///
  /// In zh, this message translates to:
  /// **'前往設定'**
  String get openSettings;

  /// No description provided for @locationRecheck.
  ///
  /// In zh, this message translates to:
  /// **'我已開啟，重新檢查'**
  String get locationRecheck;

  /// No description provided for @tryAgain.
  ///
  /// In zh, this message translates to:
  /// **'再試一次'**
  String get tryAgain;

  /// No description provided for @leaveApp.
  ///
  /// In zh, this message translates to:
  /// **'離開'**
  String get leaveApp;

  /// No description provided for @whispersNearby.
  ///
  /// In zh, this message translates to:
  /// **'你附近有 {count} 則低語，點信封讀讀看。'**
  String whispersNearby(int count);

  /// No description provided for @whisperPassed.
  ///
  /// In zh, this message translates to:
  /// **'你經過了一則低語，點信封讀讀看。'**
  String get whisperPassed;

  /// No description provided for @whisperLeft.
  ///
  /// In zh, this message translates to:
  /// **'你的低語留在這裡了，7 天後消散。'**
  String get whisperLeft;

  /// No description provided for @timeWhisperSealedYear.
  ///
  /// In zh, this message translates to:
  /// **'已封存。一年後，回到這裡就能打開。'**
  String get timeWhisperSealedYear;

  /// No description provided for @timeWhisperSealedMonth.
  ///
  /// In zh, this message translates to:
  /// **'已封存。一個月後，回到這裡就能打開。'**
  String get timeWhisperSealedMonth;

  /// No description provided for @whisperWithdrawn.
  ///
  /// In zh, this message translates to:
  /// **'低語已經收回。'**
  String get whisperWithdrawn;

  /// No description provided for @whisperMineLabel.
  ///
  /// In zh, this message translates to:
  /// **'你留下的低語'**
  String get whisperMineLabel;

  /// No description provided for @whisperTapToRead.
  ///
  /// In zh, this message translates to:
  /// **'一則低語，點一下閱讀'**
  String get whisperTapToRead;

  /// No description provided for @noMoodYet.
  ///
  /// In zh, this message translates to:
  /// **'無言中...'**
  String get noMoodYet;

  /// No description provided for @knockWithdrawnByLeaving.
  ///
  /// In zh, this message translates to:
  /// **'對方已沒入城市，悄悄收回敲門聲…'**
  String get knockWithdrawnByLeaving;

  /// No description provided for @knockCardTitle.
  ///
  /// In zh, this message translates to:
  /// **'片刻交集'**
  String get knockCardTitle;

  /// No description provided for @knockCardBody.
  ///
  /// In zh, this message translates to:
  /// **'{name} 正在敲門，\n想與你產生交集…'**
  String knockCardBody(String name);

  /// No description provided for @skip.
  ///
  /// In zh, this message translates to:
  /// **'略過'**
  String get skip;

  /// No description provided for @decline.
  ///
  /// In zh, this message translates to:
  /// **'婉拒'**
  String get decline;

  /// No description provided for @accept.
  ///
  /// In zh, this message translates to:
  /// **'同意'**
  String get accept;

  /// No description provided for @reportThisPerson.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這個人'**
  String get reportThisPerson;

  /// No description provided for @cityQuietTonight.
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市還很安靜'**
  String get cityQuietTonight;

  /// No description provided for @cityMoodChip.
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市 · {mood} {percent}%'**
  String cityMoodChip(String mood, String percent);

  /// No description provided for @cityMoodChipLabel.
  ///
  /// In zh, this message translates to:
  /// **'{text}，查看城市心情天氣'**
  String cityMoodChipLabel(String text);

  /// No description provided for @cityMoodTitle.
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市心情'**
  String get cityMoodTitle;

  /// No description provided for @cityMoodQuietCount.
  ///
  /// In zh, this message translates to:
  /// **'城市還很安靜，今晚有 {total} 個人留下心情。'**
  String cityMoodQuietCount(int total);

  /// No description provided for @cityMoodCount.
  ///
  /// In zh, this message translates to:
  /// **'20 公里內，今晚有 {total} 個人留下心情'**
  String cityMoodCount(int total);

  /// No description provided for @cityMoodQuietInvite.
  ///
  /// In zh, this message translates to:
  /// **'多一點心情，城市就多一點光。寫下此刻的你，成為點亮城市的人。'**
  String get cityMoodQuietInvite;

  /// No description provided for @cityMoodFootnote.
  ///
  /// In zh, this message translates to:
  /// **'匿名統計 24 小時內的心情；少於 10 人時不顯示比例。'**
  String get cityMoodFootnote;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'關閉'**
  String get close;

  /// No description provided for @emptyRadarTitle.
  ///
  /// In zh, this message translates to:
  /// **'你是今晚第一道光'**
  String get emptyRadarTitle;

  /// No description provided for @emptyRadarBody.
  ///
  /// In zh, this message translates to:
  /// **'附近還沒有人。你的心情已經在城市裡發光，\n有人經過時，就會看見你。也可以留一則低語，給下一個經過這裡的人。'**
  String get emptyRadarBody;

  /// No description provided for @emptyRadarCityMood.
  ///
  /// In zh, this message translates to:
  /// **'今晚城市裡有 {total} 個人，多半感到「{mood}」'**
  String emptyRadarCityMood(String total, String mood);

  /// No description provided for @inviteFriends.
  ///
  /// In zh, this message translates to:
  /// **'邀請朋友點亮街區'**
  String get inviteFriends;

  /// No description provided for @shareMoodCard.
  ///
  /// In zh, this message translates to:
  /// **'分享我的心情卡'**
  String get shareMoodCard;

  /// No description provided for @editYourMood.
  ///
  /// In zh, this message translates to:
  /// **'編輯你的心情'**
  String get editYourMood;

  /// No description provided for @resonanceTonight.
  ///
  /// In zh, this message translates to:
  /// **'今晚 {count} 道微光與你共鳴'**
  String resonanceTonight(int count);

  /// No description provided for @dockNicknameMood.
  ///
  /// In zh, this message translates to:
  /// **'{nickname} · 你的心情'**
  String dockNicknameMood(String nickname);

  /// No description provided for @dockTapToEdit.
  ///
  /// In zh, this message translates to:
  /// **'你的心情 · 點一下修改'**
  String get dockTapToEdit;

  /// No description provided for @leaveWhisper.
  ///
  /// In zh, this message translates to:
  /// **'留下一則低語'**
  String get leaveWhisper;

  /// No description provided for @settings.
  ///
  /// In zh, this message translates to:
  /// **'設定'**
  String get settings;

  /// No description provided for @nightlyReminder.
  ///
  /// In zh, this message translates to:
  /// **'每晚提醒'**
  String get nightlyReminder;

  /// No description provided for @nightlyReminderSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'每晚 21:30 一則溫和的提醒'**
  String get nightlyReminderSubtitle;

  /// No description provided for @closeSettings.
  ///
  /// In zh, this message translates to:
  /// **'關閉設定'**
  String get closeSettings;

  /// No description provided for @settingsSectionMe.
  ///
  /// In zh, this message translates to:
  /// **'我'**
  String get settingsSectionMe;

  /// No description provided for @editProfile.
  ///
  /// In zh, this message translates to:
  /// **'編輯個人狀態'**
  String get editProfile;

  /// No description provided for @editProfileSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'大頭貼、城市稱呼與心情'**
  String get editProfileSubtitle;

  /// No description provided for @manageBlockList.
  ///
  /// In zh, this message translates to:
  /// **'管理封鎖名單'**
  String get manageBlockList;

  /// No description provided for @manageBlockListSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'查看或解除被你沒入黑暗的人'**
  String get manageBlockListSubtitle;

  /// No description provided for @myTimeWhispers.
  ///
  /// In zh, this message translates to:
  /// **'我的低語穿越'**
  String get myTimeWhispers;

  /// No description provided for @myTimeWhispersSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'寫給未來的自己，只有你看得到'**
  String get myTimeWhispersSubtitle;

  /// No description provided for @myMoodTrail.
  ///
  /// In zh, this message translates to:
  /// **'我的心情軌跡'**
  String get myMoodTrail;

  /// No description provided for @myMoodTrailSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'只存在你的手機上'**
  String get myMoodTrailSubtitle;

  /// No description provided for @settingsSectionGatherings.
  ///
  /// In zh, this message translates to:
  /// **'集會'**
  String get settingsSectionGatherings;

  /// No description provided for @gatheringHost.
  ///
  /// In zh, this message translates to:
  /// **'集會主持人'**
  String get gatheringHost;

  /// No description provided for @gatheringHostSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'以你為中心 5 公里，開一場活動'**
  String get gatheringHostSubtitle;

  /// No description provided for @gatheringHosting.
  ///
  /// In zh, this message translates to:
  /// **'你正在主持 {emoji} {name}'**
  String gatheringHosting(String emoji, String name);

  /// No description provided for @settingsSectionShare.
  ///
  /// In zh, this message translates to:
  /// **'分享'**
  String get settingsSectionShare;

  /// No description provided for @shareMoodCardSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'十一張夜景插畫隨機出現，適合 IG 限時動態'**
  String get shareMoodCardSubtitle;

  /// No description provided for @inviteFriendsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'附近的人越多，城市越亮'**
  String get inviteFriendsSubtitle;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In zh, this message translates to:
  /// **'關於'**
  String get settingsSectionAbout;

  /// No description provided for @guide.
  ///
  /// In zh, this message translates to:
  /// **'操作說明'**
  String get guide;

  /// No description provided for @guideSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'從寫下心情到開一場集會，一次看懂'**
  String get guideSubtitle;

  /// No description provided for @termsOfUse.
  ///
  /// In zh, this message translates to:
  /// **'使用條款'**
  String get termsOfUse;

  /// No description provided for @privacyPolicy.
  ///
  /// In zh, this message translates to:
  /// **'隱私權政策'**
  String get privacyPolicy;

  /// No description provided for @contactUs.
  ///
  /// In zh, this message translates to:
  /// **'聯絡我們'**
  String get contactUs;

  /// No description provided for @deleteAccount.
  ///
  /// In zh, this message translates to:
  /// **'刪除帳號與資料'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'永久抹除你在城市留下的一切'**
  String get deleteAccountSubtitle;

  /// No description provided for @avatarUploadFailed.
  ///
  /// In zh, this message translates to:
  /// **'大頭貼上傳失敗，請稍後再試。'**
  String get avatarUploadFailed;

  /// No description provided for @moodEmpty.
  ///
  /// In zh, this message translates to:
  /// **'心情不能為空，給城市留下點微光吧。'**
  String get moodEmpty;

  /// No description provided for @profileSyncFailed.
  ///
  /// In zh, this message translates to:
  /// **'狀態同步失敗，請稍後再試。'**
  String get profileSyncFailed;

  /// No description provided for @profileUpdated.
  ///
  /// In zh, this message translates to:
  /// **'狀態已更新，城市正感知你的呼吸。'**
  String get profileUpdated;

  /// No description provided for @changeAvatar.
  ///
  /// In zh, this message translates to:
  /// **'更換大頭貼'**
  String get changeAvatar;

  /// No description provided for @avatarHint.
  ///
  /// In zh, this message translates to:
  /// **'輕觸更換大頭貼 · 光環是你的心情色'**
  String get avatarHint;

  /// No description provided for @cityName.
  ///
  /// In zh, this message translates to:
  /// **'城市稱呼'**
  String get cityName;

  /// No description provided for @cityNameHint.
  ///
  /// In zh, this message translates to:
  /// **'選填，例如：遊蕩的貓'**
  String get cityNameHint;

  /// No description provided for @currentMood.
  ///
  /// In zh, this message translates to:
  /// **'當下心情'**
  String get currentMood;

  /// No description provided for @currentMoodHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：漫步在微雨中 🌿'**
  String get currentMoodHint;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'儲存'**
  String get save;

  /// No description provided for @blockListTitle.
  ///
  /// In zh, this message translates to:
  /// **'沉入黑暗的名單'**
  String get blockListTitle;

  /// No description provided for @blockListEmpty.
  ///
  /// In zh, this message translates to:
  /// **'夜色清朗，你的城市未曾放逐任何人。'**
  String get blockListEmpty;

  /// No description provided for @unblock.
  ///
  /// In zh, this message translates to:
  /// **'解除放逐'**
  String get unblock;

  /// No description provided for @deleteAccountBody.
  ///
  /// In zh, this message translates to:
  /// **'你的位置、心情、城市稱呼、大頭貼、留下的低語、微光、封鎖名單與進行中的對話都會被永久刪除，無法復原。\n\n為了防止濫用，檢舉紀錄會依隱私權政策保留 1 年。'**
  String get deleteAccountBody;

  /// No description provided for @deleting.
  ///
  /// In zh, this message translates to:
  /// **'刪除中…'**
  String get deleting;

  /// No description provided for @deletePermanently.
  ///
  /// In zh, this message translates to:
  /// **'永久刪除'**
  String get deletePermanently;

  /// No description provided for @deleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'刪除沒有完成，請檢查網路後再試一次。'**
  String get deleteFailed;

  /// No description provided for @fadingEcho.
  ///
  /// In zh, this message translates to:
  /// **'歷史殘影'**
  String get fadingEcho;

  /// No description provided for @clusterCount.
  ///
  /// In zh, this message translates to:
  /// **'這裡有 {count} 個心情'**
  String clusterCount(int count);

  /// No description provided for @clusterMore.
  ///
  /// In zh, this message translates to:
  /// **'更多\n+{count}'**
  String clusterMore(int count);

  /// No description provided for @clusterBackToFirst.
  ///
  /// In zh, this message translates to:
  /// **'回到\n第一批'**
  String get clusterBackToFirst;

  /// No description provided for @fadingEchoTitle.
  ///
  /// In zh, this message translates to:
  /// **'一道歷史殘影'**
  String get fadingEchoTitle;

  /// No description provided for @encounterWith.
  ///
  /// In zh, this message translates to:
  /// **'與 {name} 的相遇'**
  String encounterWith(String name);

  /// No description provided for @fadingEchoBody.
  ///
  /// In zh, this message translates to:
  /// **'這只是一道歷史殘影，無法產生交集。'**
  String get fadingEchoBody;

  /// No description provided for @demoPersonBody.
  ///
  /// In zh, this message translates to:
  /// **'這是示範對象，由程式自動回應，不是真人。可以用它體驗敲門、聊天、微光、檢舉與封鎖。'**
  String get demoPersonBody;

  /// No description provided for @sendGlimmer.
  ///
  /// In zh, this message translates to:
  /// **'送出一道微光 (共鳴)'**
  String get sendGlimmer;

  /// No description provided for @knock.
  ///
  /// In zh, this message translates to:
  /// **'敲門 (產生交集)'**
  String get knock;

  /// No description provided for @blockAction.
  ///
  /// In zh, this message translates to:
  /// **'封鎖 (沒入黑暗)'**
  String get blockAction;

  /// No description provided for @handOverHost.
  ///
  /// In zh, this message translates to:
  /// **'轉移主持人'**
  String get handOverHost;

  /// No description provided for @report.
  ///
  /// In zh, this message translates to:
  /// **'檢舉'**
  String get report;

  /// No description provided for @confirmBlockTitle.
  ///
  /// In zh, this message translates to:
  /// **'確認封鎖'**
  String get confirmBlockTitle;

  /// No description provided for @confirmBlockBody.
  ///
  /// In zh, this message translates to:
  /// **'確定要將 {name} 沒入黑暗嗎？\n封鎖後，雙方將從彼此的城市中消失。'**
  String confirmBlockBody(String name);

  /// No description provided for @confirmBlock.
  ///
  /// In zh, this message translates to:
  /// **'確定封鎖'**
  String get confirmBlock;

  /// No description provided for @glimmerReceived.
  ///
  /// In zh, this message translates to:
  /// **'有人送你一道微光，與你的心情共鳴。'**
  String get glimmerReceived;

  /// No description provided for @glimmerSent.
  ///
  /// In zh, this message translates to:
  /// **'你送出了一道微光。'**
  String get glimmerSent;

  /// No description provided for @glimmerAlreadySent.
  ///
  /// In zh, this message translates to:
  /// **'今天已經送過微光給對方了，明天再來吧。'**
  String get glimmerAlreadySent;

  /// No description provided for @knockSent.
  ///
  /// In zh, this message translates to:
  /// **'敲門聲已送出，等待回音…'**
  String get knockSent;

  /// No description provided for @knockFailed.
  ///
  /// In zh, this message translates to:
  /// **'敲門沒有送出，請稍後再試。'**
  String get knockFailed;

  /// No description provided for @knockNoAnswer.
  ///
  /// In zh, this message translates to:
  /// **'沒有回音，敲門聲悄悄消散了。'**
  String get knockNoAnswer;

  /// No description provided for @knockDeclined.
  ///
  /// In zh, this message translates to:
  /// **'這次沒有交集，讓彼此保留一點空間。'**
  String get knockDeclined;

  /// No description provided for @knockSkipped.
  ///
  /// In zh, this message translates to:
  /// **'對方先略過了，敲門聲悄悄消散。'**
  String get knockSkipped;

  /// No description provided for @sensingCity.
  ///
  /// In zh, this message translates to:
  /// **'正在感知這座城市...'**
  String get sensingCity;

  /// 打卡後載入畫面的第二行：城市太安靜時建議進入平行宇宙或量子世界
  ///
  /// In zh, this message translates to:
  /// **'如果你的城市此刻太安靜，可以走進「平行宇宙」或「量子世界」，和其他城市的人相遇。'**
  String get sensingCityHint;

  /// No description provided for @gatheringUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'活動功能暫時無法使用，請稍後再試。'**
  String get gatheringUnavailable;

  /// No description provided for @notSentCheckNetwork.
  ///
  /// In zh, this message translates to:
  /// **'沒有送出，請檢查網路後再試一次。'**
  String get notSentCheckNetwork;

  /// No description provided for @justNow.
  ///
  /// In zh, this message translates to:
  /// **'剛剛'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In zh, this message translates to:
  /// **'{count} 分鐘前'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In zh, this message translates to:
  /// **'{count} 小時前'**
  String hoursAgo(int count);

  /// No description provided for @nextDayPrefix.
  ///
  /// In zh, this message translates to:
  /// **'隔天 '**
  String get nextDayPrefix;

  /// No description provided for @gatheringNameMissing.
  ///
  /// In zh, this message translates to:
  /// **'請幫活動取個名字。'**
  String get gatheringNameMissing;

  /// No description provided for @gatheringEmojiInvalid.
  ///
  /// In zh, this message translates to:
  /// **'活動圖標要剛好是一個表情符號。'**
  String get gatheringEmojiInvalid;

  /// No description provided for @gatheringStarted.
  ///
  /// In zh, this message translates to:
  /// **'{emoji} {name} 開始了。請參加的人把 {emoji} 加進城市稱呼。'**
  String gatheringStarted(String emoji, String name);

  /// No description provided for @startGatheringTitle.
  ///
  /// In zh, this message translates to:
  /// **'開一場集會'**
  String get startGatheringTitle;

  /// No description provided for @startGatheringLead.
  ///
  /// In zh, this message translates to:
  /// **'以你的位置為中心 5 公里。你走到哪，範圍就跟到哪。'**
  String get startGatheringLead;

  /// No description provided for @gatheringNameHint.
  ///
  /// In zh, this message translates to:
  /// **'活動名稱，例如：台北101跨年煙火秀'**
  String get gatheringNameHint;

  /// No description provided for @gatheringEmojiHint.
  ///
  /// In zh, this message translates to:
  /// **'圖標'**
  String get gatheringEmojiHint;

  /// No description provided for @gatheringEmojiHelp.
  ///
  /// In zh, this message translates to:
  /// **'活動圖標：一個表情符號。附近沒人在用才能選。'**
  String get gatheringEmojiHelp;

  /// No description provided for @gatheringEmojiJoinHelp.
  ///
  /// In zh, this message translates to:
  /// **'參加的人把 {emoji} 加進自己的城市稱呼，就會看到你的公告、收到推播。'**
  String gatheringEmojiJoinHelp(String emoji);

  /// No description provided for @start.
  ///
  /// In zh, this message translates to:
  /// **'開始'**
  String get start;

  /// No description provided for @end.
  ///
  /// In zh, this message translates to:
  /// **'結束'**
  String get end;

  /// No description provided for @gatheringMaxDuration.
  ///
  /// In zh, this message translates to:
  /// **'整場最長 24 小時，時間到自動結束。'**
  String get gatheringMaxDuration;

  /// No description provided for @starting.
  ///
  /// In zh, this message translates to:
  /// **'開始中…'**
  String get starting;

  /// No description provided for @startGathering.
  ///
  /// In zh, this message translates to:
  /// **'開始活動'**
  String get startGathering;

  /// No description provided for @gatheringEndedYouBack.
  ///
  /// In zh, this message translates to:
  /// **'{emoji} {name} 已結束，你回到了城市裡。'**
  String gatheringEndedYouBack(String emoji, String name);

  /// No description provided for @hostingTimeRange.
  ///
  /// In zh, this message translates to:
  /// **'{range} · 你正在主持'**
  String hostingTimeRange(String range);

  /// No description provided for @hostAudienceRule.
  ///
  /// In zh, this message translates to:
  /// **'5 公里內、稱呼裡有 {emoji} 的人會看到公告並收到推播。你看不到他們是誰。'**
  String hostAudienceRule(String emoji);

  /// No description provided for @postAnnouncement.
  ///
  /// In zh, this message translates to:
  /// **'發布公告'**
  String get postAnnouncement;

  /// No description provided for @announcementHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：隊伍在忠孝東路口集合'**
  String get announcementHint;

  /// No description provided for @announcementSent.
  ///
  /// In zh, this message translates to:
  /// **'公告已送出'**
  String get announcementSent;

  /// No description provided for @announcementLine.
  ///
  /// In zh, this message translates to:
  /// **'{ago}　{text}'**
  String announcementLine(String ago, String text);

  /// No description provided for @announcementHiddenSuffix.
  ///
  /// In zh, this message translates to:
  /// **'（已因多人檢舉隱藏）'**
  String get announcementHiddenSuffix;

  /// No description provided for @groupQuestion.
  ///
  /// In zh, this message translates to:
  /// **'全場提問'**
  String get groupQuestion;

  /// No description provided for @questionHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：此刻的你？'**
  String get questionHint;

  /// No description provided for @sendQuestion.
  ///
  /// In zh, this message translates to:
  /// **'送出提問'**
  String get sendQuestion;

  /// No description provided for @questionSent.
  ///
  /// In zh, this message translates to:
  /// **'提問已送出，大家會用心情回答'**
  String get questionSent;

  /// No description provided for @handOff.
  ///
  /// In zh, this message translates to:
  /// **'交棒'**
  String get handOff;

  /// No description provided for @handoffPending.
  ///
  /// In zh, this message translates to:
  /// **'已邀請 {name} 接下主持，等待回覆中…'**
  String handoffPending(String name);

  /// No description provided for @theOtherPerson.
  ///
  /// In zh, this message translates to:
  /// **'對方'**
  String get theOtherPerson;

  /// No description provided for @handoffCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消交棒邀請'**
  String get handoffCancelled;

  /// No description provided for @handoffHelp.
  ///
  /// In zh, this message translates to:
  /// **'長按雷達上參加者的氣泡 →「轉移主持人」，對方同意後就由他主持，活動與公告都不會中斷。'**
  String get handoffHelp;

  /// No description provided for @confirmEndAgain.
  ///
  /// In zh, this message translates to:
  /// **'確定結束？再按一次'**
  String get confirmEndAgain;

  /// No description provided for @endGathering.
  ///
  /// In zh, this message translates to:
  /// **'結束活動'**
  String get endGathering;

  /// No description provided for @tallyHeader.
  ///
  /// In zh, this message translates to:
  /// **'「{question}」· {total} 人回答'**
  String tallyHeader(String question, int total);

  /// No description provided for @tallyQuiet.
  ///
  /// In zh, this message translates to:
  /// **'滿 10 人回答才顯示比例，避免人少時猜得出是誰。'**
  String get tallyQuiet;

  /// No description provided for @bannerYouHost.
  ///
  /// In zh, this message translates to:
  /// **'  · 你正在主持'**
  String get bannerYouHost;

  /// No description provided for @bannerHostAnnouncement.
  ///
  /// In zh, this message translates to:
  /// **'  · 主持人公告'**
  String get bannerHostAnnouncement;

  /// No description provided for @manageGathering.
  ///
  /// In zh, this message translates to:
  /// **'管理活動'**
  String get manageGathering;

  /// No description provided for @reportAnnouncement.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這則公告'**
  String get reportAnnouncement;

  /// No description provided for @expandAnnouncement.
  ///
  /// In zh, this message translates to:
  /// **'展開公告'**
  String get expandAnnouncement;

  /// No description provided for @collapseAnnouncement.
  ///
  /// In zh, this message translates to:
  /// **'收起公告'**
  String get collapseAnnouncement;

  /// No description provided for @hostHandedOffAgo.
  ///
  /// In zh, this message translates to:
  /// **'主持人已交棒 · {ago}'**
  String hostHandedOffAgo(String ago);

  /// No description provided for @announcementReportedHidden.
  ///
  /// In zh, this message translates to:
  /// **'你檢舉了這則公告，已從你的畫面移除。'**
  String get announcementReportedHidden;

  /// No description provided for @noAnnouncementHost.
  ///
  /// In zh, this message translates to:
  /// **'還沒有公告。按右上角的調整鈕發布第一則。'**
  String get noAnnouncementHost;

  /// No description provided for @noAnnouncementGuest.
  ///
  /// In zh, this message translates to:
  /// **'主持人還沒有發公告。'**
  String get noAnnouncementGuest;

  /// No description provided for @hostAsks.
  ///
  /// In zh, this message translates to:
  /// **'主持人問：{question}'**
  String hostAsks(String question);

  /// No description provided for @answeredNote.
  ///
  /// In zh, this message translates to:
  /// **'已回答。主持人只會看到全場的心情比例。'**
  String get answeredNote;

  /// No description provided for @answerHint.
  ///
  /// In zh, this message translates to:
  /// **'用一句心情回答'**
  String get answerHint;

  /// No description provided for @sendAnswer.
  ///
  /// In zh, this message translates to:
  /// **'送出回答'**
  String get sendAnswer;

  /// No description provided for @handoffInvited.
  ///
  /// In zh, this message translates to:
  /// **'已邀請 {name} 接下主持，等對方回覆（5 分鐘內有效）。'**
  String handoffInvited(String name);

  /// No description provided for @handoffTitle.
  ///
  /// In zh, this message translates to:
  /// **'把活動交給 {name}'**
  String handoffTitle(String name);

  /// No description provided for @handoffBody.
  ///
  /// In zh, this message translates to:
  /// **'對方同意後，由他主持這場活動；名稱、公告與提問都會留著。你會變回參加者。'**
  String get handoffBody;

  /// No description provided for @handoffPublic.
  ///
  /// In zh, this message translates to:
  /// **'公開交棒'**
  String get handoffPublic;

  /// No description provided for @handoffPublicHelp.
  ///
  /// In zh, this message translates to:
  /// **'通知所有參加者「主持人已交棒」'**
  String get handoffPublicHelp;

  /// No description provided for @handoffQuiet.
  ///
  /// In zh, this message translates to:
  /// **'安靜交棒'**
  String get handoffQuiet;

  /// No description provided for @handoffQuietHelp.
  ///
  /// In zh, this message translates to:
  /// **'不通知任何人，只有雷達上的「主持」光環換人'**
  String get handoffQuietHelp;

  /// No description provided for @sending.
  ///
  /// In zh, this message translates to:
  /// **'送出中…'**
  String get sending;

  /// No description provided for @sendInvite.
  ///
  /// In zh, this message translates to:
  /// **'送出邀請'**
  String get sendInvite;

  /// No description provided for @youAreNowHost.
  ///
  /// In zh, this message translates to:
  /// **'你現在是 {emoji} {name} 的主持人。'**
  String youAreNowHost(String emoji, String name);

  /// No description provided for @handoffOfferTitle.
  ///
  /// In zh, this message translates to:
  /// **'想請你接下主持'**
  String get handoffOfferTitle;

  /// No description provided for @handoffOfferBody.
  ///
  /// In zh, this message translates to:
  /// **'主持人想把「{name}」交給你。接下後，你可以發公告、提問與結束活動，也要對公告內容負責。'**
  String handoffOfferBody(String name);

  /// No description provided for @processing.
  ///
  /// In zh, this message translates to:
  /// **'處理中…'**
  String get processing;

  /// No description provided for @acceptHosting.
  ///
  /// In zh, this message translates to:
  /// **'接下主持'**
  String get acceptHosting;

  /// No description provided for @guideS1Title.
  ///
  /// In zh, this message translates to:
  /// **'1. 走進城市'**
  String get guideS1Title;

  /// No description provided for @guideS1L1.
  ///
  /// In zh, this message translates to:
  /// **'第一次開啟時，請確認你已年滿 18 歲，並允許「使用 App 時」取得精確位置；沒有精確位置，雷達無法運作。'**
  String get guideS1L1;

  /// No description provided for @guideS1L2.
  ///
  /// In zh, this message translates to:
  /// **'寫下一句此刻的心情（最多 20 個字），勾選同意《使用條款》與《隱私權政策》，按「在這裡打卡，走進城市」。'**
  String get guideS1L2;

  /// No description provided for @guideS1L3.
  ///
  /// In zh, this message translates to:
  /// **'不需要手機號碼、Email 或真名。帳號是匿名的，綁定在這支手機上。'**
  String get guideS1L3;

  /// No description provided for @guideS1L4.
  ///
  /// In zh, this message translates to:
  /// **'心情的顏色由字裡的關鍵字決定：「開心、笑」金黃，「難過、哭」藍，「生氣、怒」橘紅，「平靜、發呆」綠，「熱情」橘，「愛、心」粉紅，其他是淡紫。'**
  String get guideS1L4;

  /// No description provided for @guideS1L5.
  ///
  /// In zh, this message translates to:
  /// **'打卡：每次打開 App 都要自己按下打卡，附近的人才看得到你的心情與大概的位置，你也才看得到他們；不會自動打卡。別人看到的是你打卡的地方，不會跟著你移動。走離打卡的地方超過 1 公里，雷達下方會出現「在這裡重新打卡」；App 在背景超過 30 分鐘，回來時也要重新打卡。'**
  String get guideS1L5;

  /// No description provided for @guideS2Title.
  ///
  /// In zh, this message translates to:
  /// **'2. 底部選單'**
  String get guideS2Title;

  /// No description provided for @guideS2L1.
  ///
  /// In zh, this message translates to:
  /// **'點左邊自己的頭像：編輯大頭貼、城市稱呼（最多 10 個字）與心情。'**
  String get guideS2L1;

  /// No description provided for @guideS2L2.
  ///
  /// In zh, this message translates to:
  /// **'筆記圖示：在這裡留下一則低語。'**
  String get guideS2L2;

  /// No description provided for @guideS2L3.
  ///
  /// In zh, this message translates to:
  /// **'分享圖示：把此刻的心情做成一張夜景卡片。'**
  String get guideS2L3;

  /// No description provided for @guideS2L4.
  ///
  /// In zh, this message translates to:
  /// **'最右邊的調整圖示：打開設定。'**
  String get guideS2L4;

  /// No description provided for @guideS3Title.
  ///
  /// In zh, this message translates to:
  /// **'3. 雷達與氣泡'**
  String get guideS3Title;

  /// No description provided for @guideS3L1.
  ///
  /// In zh, this message translates to:
  /// **'雷達上會浮現 5 公里內其他人的心情氣泡，只顯示分級的距離（例如「100m 內」），不顯示地址。'**
  String get guideS3L1;

  /// No description provided for @guideS3L2.
  ///
  /// In zh, this message translates to:
  /// **'雷達上只會出現此刻打卡、開著 App 的人；對方離開或切到其他 App，氣泡就會立刻消失，不留殘影。'**
  String get guideS3L2;

  /// No description provided for @guideS3L3.
  ///
  /// In zh, this message translates to:
  /// **'雙指可以放大縮小地圖。轉動手機，雷達會跟著你面向的方向轉。'**
  String get guideS3L3;

  /// No description provided for @guideS3L4.
  ///
  /// In zh, this message translates to:
  /// **'氣泡太密集時會合成一顆光球「這裡有 N 個心情」，點一下就展開成一圈，每顆都點得到；點中間或空白處收起。'**
  String get guideS3L4;

  /// No description provided for @guideS3L5.
  ///
  /// In zh, this message translates to:
  /// **'名字前有「示範」的是示範對象，由程式自動回應，不是真人，可以用來體驗所有功能。平行宇宙列出的每座城市，中央車站附近也有示範對象，暱稱和心情用當地語言。'**
  String get guideS3L5;

  /// No description provided for @guideS3L6.
  ///
  /// In zh, this message translates to:
  /// **'附近都沒有人時，畫面下方會出現「你是今晚第一道光」，可以邀請朋友一起點亮街區。'**
  String get guideS3L6;

  /// No description provided for @guideS4Title.
  ///
  /// In zh, this message translates to:
  /// **'4. 敲門與聊天'**
  String get guideS4Title;

  /// No description provided for @guideS4L1.
  ///
  /// In zh, this message translates to:
  /// **'長按別人的氣泡 →「敲門」。對方有 5 分鐘可以回應：同意、婉拒或略過。等待時，你會看到一道光從你流向對方。'**
  String get guideS4L1;

  /// No description provided for @guideS4L2.
  ///
  /// In zh, this message translates to:
  /// **'對方同意後開始對話，倒數 10 分鐘；任何一方傳新訊息就重新倒數，安靜下來就結束。'**
  String get guideS4L2;

  /// No description provided for @guideS4L3.
  ///
  /// In zh, this message translates to:
  /// **'對話結束後，訊息會從伺服器刪除。對方仍可能截圖，請斟酌分享的內容。'**
  String get guideS4L3;

  /// No description provided for @guideS4L4.
  ///
  /// In zh, this message translates to:
  /// **'有人敲你的門時，會跳出敲門卡片，可以同意、婉拒、略過，或直接檢舉。'**
  String get guideS4L4;

  /// No description provided for @guideS5Title.
  ///
  /// In zh, this message translates to:
  /// **'5. 微光'**
  String get guideS5Title;

  /// No description provided for @guideS5L1.
  ///
  /// In zh, this message translates to:
  /// **'雙擊別人的氣泡，或長按選「送出一道微光」，讓對方知道有人看見了，不需要開口。'**
  String get guideS5L1;

  /// No description provided for @guideS5L2.
  ///
  /// In zh, this message translates to:
  /// **'對方只會看到「今晚 N 道微光與你共鳴」，永遠不知道是誰送的。同一個人 24 小時內只能送一次。'**
  String get guideS5L2;

  /// No description provided for @guideS6Title.
  ///
  /// In zh, this message translates to:
  /// **'6. 低語'**
  String get guideS6Title;

  /// No description provided for @guideS6L1.
  ///
  /// In zh, this message translates to:
  /// **'按底部選單的筆記圖示，在你所在的地方留下一句話（最多 60 個字）。'**
  String get guideS6L1;

  /// No description provided for @guideS6L2.
  ///
  /// In zh, this message translates to:
  /// **'接下來 7 天，經過那一帶 300 公尺內的人會在雷達上看到信封，打開就能讀到。'**
  String get guideS6L2;

  /// No description provided for @guideS6L3.
  ///
  /// In zh, this message translates to:
  /// **'低語永遠匿名；每人同時最多留 3 則、每 10 分鐘最多 1 則，可以隨時收回。'**
  String get guideS6L3;

  /// No description provided for @guideS6L4.
  ///
  /// In zh, this message translates to:
  /// **'低語穿越：寫低語時選「寄給未來的自己」，再選一個月後或一年後。只有你看得到；時間到了會通知你，回到那裡 100 公尺內就會自動打開，讀過一次就會消失。雷達上只有你看得到一個小沙漏（上鎖／解鎖），不能點。每人同時最多 5 封，設定 →「我的低語穿越」可以查看或刪除。'**
  String get guideS6L4;

  /// No description provided for @guideS7Title.
  ///
  /// In zh, this message translates to:
  /// **'7. 城市心情天氣'**
  String get guideS7Title;

  /// No description provided for @guideS7L1.
  ///
  /// In zh, this message translates to:
  /// **'左上角的標籤顯示 20 公里內、24 小時內大家最多的心情；點一下看完整比例。'**
  String get guideS7L1;

  /// No description provided for @guideS7L2.
  ///
  /// In zh, this message translates to:
  /// **'少於 10 人時不顯示比例，避免猜得出是誰。'**
  String get guideS7L2;

  /// No description provided for @guideS8Title.
  ///
  /// In zh, this message translates to:
  /// **'8. 集會'**
  String get guideS8Title;

  /// No description provided for @guideS8L1.
  ///
  /// In zh, this message translates to:
  /// **'開活動：設定 → 集會主持人 → 填活動名稱、一個表情符號當圖標、開始與結束時間（最長 24 小時）→ 開始活動。'**
  String get guideS8L1;

  /// No description provided for @guideS8L2.
  ///
  /// In zh, this message translates to:
  /// **'範圍是以主持人打卡的地方為中心 5 公里；主持人重新打卡，範圍就跟著移動。主持人在雷達上有一圈光環和「主持」標示。'**
  String get guideS8L2;

  /// No description provided for @guideS8L3.
  ///
  /// In zh, this message translates to:
  /// **'主持人可以發公告（不限次數）、提出全場提問，也可以隨時結束活動。'**
  String get guideS8L3;

  /// No description provided for @guideS8L4.
  ///
  /// In zh, this message translates to:
  /// **'參加：把活動的圖標加進你的城市稱呼（例如「遊蕩的貓🌈」），人在範圍內就會看到雷達上方的置頂公告，並收到推播。把圖標移除就退出。'**
  String get guideS8L4;

  /// No description provided for @guideS8L5.
  ///
  /// In zh, this message translates to:
  /// **'全場提問：用一句心情回答；主持人只看得到全場的心情比例，看不到誰回答了什麼，少於 10 人時不顯示比例。'**
  String get guideS8L5;

  /// No description provided for @guideS8L6.
  ///
  /// In zh, this message translates to:
  /// **'同一個圖標在同一區域同時只能有一場活動；活動結束後，任何人都可以用。'**
  String get guideS8L6;

  /// No description provided for @guideS8L7.
  ///
  /// In zh, this message translates to:
  /// **'交棒：主持人長按某位參加者的氣泡 →「轉移主持人」，選公開交棒（通知所有人）或安靜交棒（不通知），對方 5 分鐘內同意就由他主持，公告與提問都會留著；原主持人變回參加者，稱呼會自動補上圖標。'**
  String get guideS8L7;

  /// No description provided for @guideS9Title.
  ///
  /// In zh, this message translates to:
  /// **'9. 城市燈塔（友善廁所）'**
  String get guideS9Title;

  /// No description provided for @guideS9L1.
  ///
  /// In zh, this message translates to:
  /// **'點地圖左下角的廁所圖示打開燈塔，雷達上會出現 2 公里內的性別友善、無障礙與親子廁所，圖示旁會顯示數量；可以再點上方的三個圓形篩選，只看其中幾種。'**
  String get guideS9L1;

  /// No description provided for @guideS9L2.
  ///
  /// In zh, this message translates to:
  /// **'點一下標記可以看樓層、設施與距離，按「走路過去」用手機的地圖 App 導航。'**
  String get guideS9L2;

  /// No description provided for @guideS9L3.
  ///
  /// In zh, this message translates to:
  /// **'資料來自環境部「全國公廁建檔資料」，每月更新；沒有開放時間，「晚上可能有開」是依場所推估的。'**
  String get guideS9L3;

  /// No description provided for @guideS9L4.
  ///
  /// In zh, this message translates to:
  /// **'資料不對時可以回報（不是性別友善、晚上沒開、找不到）；同一種問題有 3 個人回報，標記會變灰並註明。'**
  String get guideS9L4;

  /// No description provided for @guideS10Title.
  ///
  /// In zh, this message translates to:
  /// **'11. 心情卡與心情軌跡'**
  String get guideS10Title;

  /// No description provided for @guideS10L1.
  ///
  /// In zh, this message translates to:
  /// **'底部選單的分享鈕可以把此刻的心情做成一張夜景卡片，適合 IG 限時動態；卡片上不會有你的位置。'**
  String get guideS10L1;

  /// No description provided for @guideS10L2.
  ///
  /// In zh, this message translates to:
  /// **'設定 →「我的心情軌跡」可以回顧你寫過的心情與地點，資料只存在你的手機上，可以隨時關閉或清除。'**
  String get guideS10L2;

  /// No description provided for @guideS11Title.
  ///
  /// In zh, this message translates to:
  /// **'18. 設定與通知'**
  String get guideS11Title;

  /// No description provided for @guideS11L1.
  ///
  /// In zh, this message translates to:
  /// **'「每晚提醒」：每天 21:30 一則溫和的提醒，可以在設定裡開關。'**
  String get guideS11L1;

  /// No description provided for @guideS11L2.
  ///
  /// In zh, this message translates to:
  /// **'敲門、新訊息、微光與集會公告會以推播通知你；可以在手機的系統設定裡關閉。'**
  String get guideS11L2;

  /// No description provided for @guideS11L3.
  ///
  /// In zh, this message translates to:
  /// **'每週五 21:00–23:00 是「點亮之夜」，大家一起上線，城市最亮。'**
  String get guideS11L3;

  /// No description provided for @guideS12Title.
  ///
  /// In zh, this message translates to:
  /// **'19. 檢舉與封鎖'**
  String get guideS12Title;

  /// No description provided for @guideS12L1.
  ///
  /// In zh, this message translates to:
  /// **'長按氣泡、敲門卡片、聊天室右上角、低語與集會公告都可以檢舉。檢舉後，那個人或那則內容會立刻從你的畫面消失，聊天室也會立即結束；我們會在 24 小時內處理。'**
  String get guideS12L1;

  /// No description provided for @guideS12L2.
  ///
  /// In zh, this message translates to:
  /// **'心情、稱呼、低語、聊天訊息與集會公告都會自動過濾不當字詞、電話與網址等聯絡方式。'**
  String get guideS12L2;

  /// No description provided for @guideS12L3.
  ///
  /// In zh, this message translates to:
  /// **'封鎖後，雙方會從彼此的雷達上消失，也不能再敲門或送微光。設定 →「管理封鎖名單」可以解除。'**
  String get guideS12L3;

  /// No description provided for @guideS12L4.
  ///
  /// In zh, this message translates to:
  /// **'遇到立即的危險，請直接撥打 110。'**
  String get guideS12L4;

  /// No description provided for @guideS13Title.
  ///
  /// In zh, this message translates to:
  /// **'20. 隱私與帳號'**
  String get guideS13Title;

  /// No description provided for @guideS13L1.
  ///
  /// In zh, this message translates to:
  /// **'只有在你打卡之後，附近的人才看得到你的心情、城市稱呼、大頭貼與大概的距離；他們看到的是你打卡的地方，不是即時位置。'**
  String get guideS13L1;

  /// No description provided for @guideS13L2.
  ///
  /// In zh, this message translates to:
  /// **'設定 →「刪除帳號與資料」可以隨時永久刪除你在城市留下的一切。'**
  String get guideS13L2;

  /// No description provided for @guideS13L3.
  ///
  /// In zh, this message translates to:
  /// **'有任何問題，設定 →「聯絡我們」或寫信到 service.softchip@gmail.com。'**
  String get guideS13L3;

  /// No description provided for @guideS14Title.
  ///
  /// In zh, this message translates to:
  /// **'12. 平行宇宙'**
  String get guideS14Title;

  /// No description provided for @guideS14L1.
  ///
  /// In zh, this message translates to:
  /// **'點雷達右上角的地球圖示開啟，再點一次關閉。每次打開 App 都是關閉的。'**
  String get guideS14L1;

  /// No description provided for @guideS14L2.
  ///
  /// In zh, this message translates to:
  /// **'台灣各縣市以各自的中央車站為中心（例如大台北是台北車站、桃園是桃園車站），對應到國外的城市：日本、韓國、香港、澳門、新加坡、馬來西亞、印尼、越南、泰國、菲律賓、澳洲、紐西蘭、印度、巴西、阿根廷與南非；國外的城市則對應到台灣。'**
  String get guideS14L2;

  /// No description provided for @guideS14L3.
  ///
  /// In zh, this message translates to:
  /// **'你離車站往哪個方向、多遠，在對方的城市就出現在離對方車站同樣方向、同樣距離的地方，並模糊到約 500 公尺，沒有人看得到你的真實位置。'**
  String get guideS14L3;

  /// No description provided for @guideS14L4.
  ///
  /// In zh, this message translates to:
  /// **'只要你或對方其中一方開啟就看得到：你開啟時，看得到對方城市所有正開著 App 的人；你沒開時，只看得到有開啟的人。只有已打卡、正開著 App 的人會出現在其他城市。'**
  String get guideS14L4;

  /// No description provided for @guideS14L5.
  ///
  /// In zh, this message translates to:
  /// **'平行宇宙的人有虛線光環，並標示所在的城市；一樣可以送微光、敲門和聊天。低語、低語穿越與集會都只留在當地。'**
  String get guideS14L5;

  /// No description provided for @guideS15Title.
  ///
  /// In zh, this message translates to:
  /// **'16. 翻譯'**
  String get guideS15Title;

  /// No description provided for @guideS15L1.
  ///
  /// In zh, this message translates to:
  /// **'聊天時，對方的訊息跟你的語言不同，下方會出現「點一下翻譯」；點一下就翻成你的語言，再點一下看原文。'**
  String get guideS15L1;

  /// No description provided for @guideS15L2.
  ///
  /// In zh, this message translates to:
  /// **'雷達上的心情氣泡也一樣：跟你的語言不同時，點一下就翻譯，再點一下回到原文。'**
  String get guideS15L2;

  /// No description provided for @guideS15L3.
  ///
  /// In zh, this message translates to:
  /// **'翻譯完全在手機上進行，文字不會上傳。iPhone 使用 Apple 內建的翻譯，第一次翻某種語言時系統會問你要不要下載；Android 使用 Google ML Kit，第一次會先問你，再下載約 30 MB 的語言模型。iPhone 暫時無法翻譯馬來文。'**
  String get guideS15L3;

  /// No description provided for @guideIntro.
  ///
  /// In zh, this message translates to:
  /// **'城市低語是一座夜裡的城市：寫下一句此刻的心情，看見附近的人此刻的感受。'**
  String get guideIntro;

  /// No description provided for @beaconGender.
  ///
  /// In zh, this message translates to:
  /// **'性別友善'**
  String get beaconGender;

  /// No description provided for @beaconAccessible.
  ///
  /// In zh, this message translates to:
  /// **'無障礙'**
  String get beaconAccessible;

  /// No description provided for @beaconFamily.
  ///
  /// In zh, this message translates to:
  /// **'親子'**
  String get beaconFamily;

  /// No description provided for @beaconReportNotGender.
  ///
  /// In zh, this message translates to:
  /// **'不是性別友善'**
  String get beaconReportNotGender;

  /// No description provided for @beaconReportClosed.
  ///
  /// In zh, this message translates to:
  /// **'晚上沒開'**
  String get beaconReportClosed;

  /// No description provided for @beaconReportMissing.
  ///
  /// In zh, this message translates to:
  /// **'找不到這間廁所'**
  String get beaconReportMissing;

  /// No description provided for @beaconFlagNotGender.
  ///
  /// In zh, this message translates to:
  /// **'有人回報：不是性別友善'**
  String get beaconFlagNotGender;

  /// No description provided for @beaconFlagClosed.
  ///
  /// In zh, this message translates to:
  /// **'有人回報：晚上沒開'**
  String get beaconFlagClosed;

  /// No description provided for @beaconFlagMissing.
  ///
  /// In zh, this message translates to:
  /// **'有人回報：找不到'**
  String get beaconFlagMissing;

  /// No description provided for @beaconDefaultName.
  ///
  /// In zh, this message translates to:
  /// **'公廁'**
  String get beaconDefaultName;

  /// No description provided for @meters.
  ///
  /// In zh, this message translates to:
  /// **'{m} 公尺'**
  String meters(int m);

  /// No description provided for @kilometers.
  ///
  /// In zh, this message translates to:
  /// **'{km} 公里'**
  String kilometers(String km);

  /// No description provided for @beaconUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'城市燈塔暫時無法使用，請稍後再試。'**
  String get beaconUnavailable;

  /// No description provided for @notConnectedCheckNetwork.
  ///
  /// In zh, this message translates to:
  /// **'沒有連上，請檢查網路後再試一次。'**
  String get notConnectedCheckNetwork;

  /// No description provided for @beaconMarkerLabel.
  ///
  /// In zh, this message translates to:
  /// **'{features}廁所，{name}，{distance}'**
  String beaconMarkerLabel(String features, String name, String distance);

  /// No description provided for @listSeparator.
  ///
  /// In zh, this message translates to:
  /// **'、'**
  String get listSeparator;

  /// No description provided for @beaconToggleOff.
  ///
  /// In zh, this message translates to:
  /// **'關閉城市燈塔（友善廁所），附近 {count} 間'**
  String beaconToggleOff(int count);

  /// No description provided for @beaconToggleOn.
  ///
  /// In zh, this message translates to:
  /// **'打開城市燈塔（友善廁所）'**
  String get beaconToggleOn;

  /// No description provided for @beaconFilterOnly.
  ///
  /// In zh, this message translates to:
  /// **'只看{feature}'**
  String beaconFilterOnly(String feature);

  /// No description provided for @beaconMaybeOpenNight.
  ///
  /// In zh, this message translates to:
  /// **'晚上可能有開（推估）'**
  String get beaconMaybeOpenNight;

  /// No description provided for @beaconMaybeDaytime.
  ///
  /// In zh, this message translates to:
  /// **'可能只在白天開（推估）'**
  String get beaconMaybeDaytime;

  /// No description provided for @walkThere.
  ///
  /// In zh, this message translates to:
  /// **'走路過去'**
  String get walkThere;

  /// No description provided for @beaconWrongData.
  ///
  /// In zh, this message translates to:
  /// **'資料不對嗎？'**
  String get beaconWrongData;

  /// No description provided for @beaconThanks.
  ///
  /// In zh, this message translates to:
  /// **'謝謝你，已經收到「{reason}」的回報。'**
  String beaconThanks(String reason);

  /// No description provided for @beaconSource.
  ///
  /// In zh, this message translates to:
  /// **'資料來源：環境部「全國公廁建檔資料」，每月更新。開放時間是依場所推估的。'**
  String get beaconSource;

  /// No description provided for @invite1.
  ///
  /// In zh, this message translates to:
  /// **'我在城市低語點亮了一道光。附近的人越多，街區就越亮，一起來點亮我們的街區吧：'**
  String get invite1;

  /// No description provided for @invite2.
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市有點安靜。來城市低語寫下一句心情，讓我們的街區亮起來：'**
  String get invite2;

  /// No description provided for @invite3.
  ///
  /// In zh, this message translates to:
  /// **'不用加好友、不用真名，只要一句此刻的心情。來城市低語找我：'**
  String get invite3;

  /// No description provided for @invite4.
  ///
  /// In zh, this message translates to:
  /// **'我在城市低語留了一盞燈給你。打開 App，看看今晚附近的人都在想什麼：'**
  String get invite4;

  /// No description provided for @invite5.
  ///
  /// In zh, this message translates to:
  /// **'每週五晚上九點是城市低語的點亮之夜，一起上線，讓雷達亮成一片吧：'**
  String get invite5;

  /// No description provided for @invite6.
  ///
  /// In zh, this message translates to:
  /// **'想找個地方說說今天的心情嗎？城市低語是匿名的，說完就消散：'**
  String get invite6;

  /// No description provided for @invite7.
  ///
  /// In zh, this message translates to:
  /// **'走在路上的時候，你會好奇擦肩而過的人在想什麼嗎？來城市低語看看：'**
  String get invite7;

  /// No description provided for @invite8.
  ///
  /// In zh, this message translates to:
  /// **'我在這條街留下了一則低語，經過的人才讀得到。你也來留一則吧：'**
  String get invite8;

  /// No description provided for @invite9.
  ///
  /// In zh, this message translates to:
  /// **'城市低語是一張夜裡的心情地圖。人越多越好玩，來幫我們的街區多點一道光：'**
  String get invite9;

  /// No description provided for @invite10.
  ///
  /// In zh, this message translates to:
  /// **'今晚的你，心情是什麼顏色？來城市低語寫下來，我在附近等你的光：'**
  String get invite10;

  /// No description provided for @shareInvite.
  ///
  /// In zh, this message translates to:
  /// **'分享邀請'**
  String get shareInvite;

  /// No description provided for @inviteSubject.
  ///
  /// In zh, this message translates to:
  /// **'一起來點亮我們的街區'**
  String get inviteSubject;

  /// No description provided for @shareMoodCardButton.
  ///
  /// In zh, this message translates to:
  /// **'分享心情卡'**
  String get shareMoodCardButton;

  /// No description provided for @moodShareText.
  ///
  /// In zh, this message translates to:
  /// **'我在城市低語留下了此刻的心情：「{mood}」\n今晚，你的心情也在城市裡發光嗎？'**
  String moodShareText(String mood);

  /// No description provided for @shareFailed.
  ///
  /// In zh, this message translates to:
  /// **'沒有分享出去，請再試一次。'**
  String get shareFailed;

  /// No description provided for @shuffleCard.
  ///
  /// In zh, this message translates to:
  /// **'換一張 · {current} / {total}'**
  String shuffleCard(int current, int total);

  /// No description provided for @preparing.
  ///
  /// In zh, this message translates to:
  /// **'準備中…'**
  String get preparing;

  /// No description provided for @sendLinkToFriends.
  ///
  /// In zh, this message translates to:
  /// **'傳連結給朋友（LINE、Messenger）'**
  String get sendLinkToFriends;

  /// No description provided for @partLateNight.
  ///
  /// In zh, this message translates to:
  /// **'深夜'**
  String get partLateNight;

  /// No description provided for @partMorning.
  ///
  /// In zh, this message translates to:
  /// **'早晨'**
  String get partMorning;

  /// No description provided for @partAfternoon.
  ///
  /// In zh, this message translates to:
  /// **'午後'**
  String get partAfternoon;

  /// No description provided for @partDusk.
  ///
  /// In zh, this message translates to:
  /// **'黃昏'**
  String get partDusk;

  /// No description provided for @partNight.
  ///
  /// In zh, this message translates to:
  /// **'夜晚'**
  String get partNight;

  /// No description provided for @cardInviteEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'邀請你'**
  String get cardInviteEyebrow;

  /// No description provided for @cardMoodEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'此刻的心情'**
  String get cardMoodEyebrow;

  /// No description provided for @cardInviteTitle.
  ///
  /// In zh, this message translates to:
  /// **'一起來點亮\n我們的街區'**
  String get cardInviteTitle;

  /// No description provided for @cardInviteBody.
  ///
  /// In zh, this message translates to:
  /// **'我在城市低語點亮了一道光。\n附近的人越多，街區就越亮。'**
  String get cardInviteBody;

  /// No description provided for @cardMoodFooter.
  ///
  /// In zh, this message translates to:
  /// **'{date} · {partOfDay}\n在城市的某個角落'**
  String cardMoodFooter(String date, String partOfDay);

  /// No description provided for @whisperUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'低語暫時無法使用，請稍後再試。'**
  String get whisperUnavailable;

  /// No description provided for @whisperNotSent.
  ///
  /// In zh, this message translates to:
  /// **'低語沒有送出，請檢查網路後再試一次。'**
  String get whisperNotSent;

  /// No description provided for @daysAgo.
  ///
  /// In zh, this message translates to:
  /// **'{count} 天前'**
  String daysAgo(int count);

  /// No description provided for @timeWhisperTitle.
  ///
  /// In zh, this message translates to:
  /// **'低語穿越'**
  String get timeWhisperTitle;

  /// No description provided for @timeWhisperLead.
  ///
  /// In zh, this message translates to:
  /// **'寫給未來的自己。時間到了，回到這裡才能打開。'**
  String get timeWhisperLead;

  /// No description provided for @whisperLead.
  ///
  /// In zh, this message translates to:
  /// **'寫給下一個經過這裡的人。'**
  String get whisperLead;

  /// No description provided for @toPassersBy.
  ///
  /// In zh, this message translates to:
  /// **'給經過的人'**
  String get toPassersBy;

  /// No description provided for @toFutureSelf.
  ///
  /// In zh, this message translates to:
  /// **'寄給未來的自己'**
  String get toFutureSelf;

  /// No description provided for @inOneMonth.
  ///
  /// In zh, this message translates to:
  /// **'一個月後'**
  String get inOneMonth;

  /// No description provided for @inOneYear.
  ///
  /// In zh, this message translates to:
  /// **'一年後'**
  String get inOneYear;

  /// No description provided for @timeWhisperHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：明年此地再見。希望那時的你，過得比現在好。'**
  String get timeWhisperHint;

  /// No description provided for @whisperHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：這裡的夕陽很美，記得抬頭看看。'**
  String get whisperHint;

  /// No description provided for @timeWhisperCaptionYear.
  ///
  /// In zh, this message translates to:
  /// **'只有你看得到 · 一年後解封並通知你 · 回到 100 公尺內打開'**
  String get timeWhisperCaptionYear;

  /// No description provided for @timeWhisperCaptionMonth.
  ///
  /// In zh, this message translates to:
  /// **'只有你看得到 · 一個月後解封並通知你 · 回到 100 公尺內打開'**
  String get timeWhisperCaptionMonth;

  /// No description provided for @whisperCaption.
  ///
  /// In zh, this message translates to:
  /// **'7 天後消散 · 不會顯示你是誰 · 只透露你曾在這一帶'**
  String get whisperCaption;

  /// No description provided for @sealHere.
  ///
  /// In zh, this message translates to:
  /// **'封存在這裡'**
  String get sealHere;

  /// No description provided for @leaveHere.
  ///
  /// In zh, this message translates to:
  /// **'留在這裡'**
  String get leaveHere;

  /// No description provided for @aWhisper.
  ///
  /// In zh, this message translates to:
  /// **'一則低語'**
  String get aWhisper;

  /// No description provided for @whisperLeftAgo.
  ///
  /// In zh, this message translates to:
  /// **'{ago}留在這一帶'**
  String whisperLeftAgo(String ago);

  /// No description provided for @whisperCollectedBy.
  ///
  /// In zh, this message translates to:
  /// **'已被 {count} 個人收下'**
  String whisperCollectedBy(int count);

  /// No description provided for @whisperNobodyYet.
  ///
  /// In zh, this message translates to:
  /// **'還沒有人經過'**
  String get whisperNobodyYet;

  /// No description provided for @withdrawWhisper.
  ///
  /// In zh, this message translates to:
  /// **'收回這則低語'**
  String get withdrawWhisper;

  /// No description provided for @whisperCollected.
  ///
  /// In zh, this message translates to:
  /// **'你收下了這則低語。'**
  String get whisperCollected;

  /// No description provided for @whisperReadersBefore.
  ///
  /// In zh, this message translates to:
  /// **'在你之前，已經有 {count} 個人經過這裡。'**
  String whisperReadersBefore(int count);

  /// No description provided for @whisperFirstReader.
  ///
  /// In zh, this message translates to:
  /// **'你是第一個經過這裡的人。'**
  String get whisperFirstReader;

  /// No description provided for @reportWhisper.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這則低語'**
  String get reportWhisper;

  /// No description provided for @thisWhisper.
  ///
  /// In zh, this message translates to:
  /// **'這則低語'**
  String get thisWhisper;

  /// No description provided for @chatTimeUp.
  ///
  /// In zh, this message translates to:
  /// **'時間已盡，交集消散...'**
  String get chatTimeUp;

  /// No description provided for @chatOtherLeft.
  ///
  /// In zh, this message translates to:
  /// **'對方已沒入城市...'**
  String get chatOtherLeft;

  /// No description provided for @chatEnded.
  ///
  /// In zh, this message translates to:
  /// **'交集已結束...'**
  String get chatEnded;

  /// No description provided for @chatBlockedEnded.
  ///
  /// In zh, this message translates to:
  /// **'已封鎖對方，交集結束。'**
  String get chatBlockedEnded;

  /// No description provided for @chatReportedEnded.
  ///
  /// In zh, this message translates to:
  /// **'已檢舉對方，交集結束。'**
  String get chatReportedEnded;

  /// No description provided for @anonymous.
  ///
  /// In zh, this message translates to:
  /// **'匿名'**
  String get anonymous;

  /// No description provided for @leaveChat.
  ///
  /// In zh, this message translates to:
  /// **'離開對話'**
  String get leaveChat;

  /// No description provided for @chatWith.
  ///
  /// In zh, this message translates to:
  /// **'與 {name} 的交集'**
  String chatWith(String name);

  /// No description provided for @countdownPrefix.
  ///
  /// In zh, this message translates to:
  /// **'倒數 '**
  String get countdownPrefix;

  /// No description provided for @countdownSuffix.
  ///
  /// In zh, this message translates to:
  /// **' 消散'**
  String get countdownSuffix;

  /// No description provided for @demoChatNotice.
  ///
  /// In zh, this message translates to:
  /// **'示範對話：對方由程式自動回覆，不是真人。'**
  String get demoChatNotice;

  /// No description provided for @typing.
  ///
  /// In zh, this message translates to:
  /// **'對方正在輸入中…'**
  String get typing;

  /// No description provided for @chatHint.
  ///
  /// In zh, this message translates to:
  /// **'輕聲說點什麼…'**
  String get chatHint;

  /// No description provided for @send.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get send;

  /// No description provided for @chatDissolvedApart.
  ///
  /// In zh, this message translates to:
  /// **'你們各自回到城市裡了'**
  String get chatDissolvedApart;

  /// No description provided for @knockTooOften.
  ///
  /// In zh, this message translates to:
  /// **'敲門太頻繁，請感受一下城市的呼吸...'**
  String get knockTooOften;

  /// No description provided for @otherNotNow.
  ///
  /// In zh, this message translates to:
  /// **'對方目前不想被打擾，請給彼此一點空間。'**
  String get otherNotNow;

  /// No description provided for @otherNotNowMinutes.
  ///
  /// In zh, this message translates to:
  /// **'對方目前不想被打擾，請給彼此一點空間 ({minutes} 分鐘)。'**
  String otherNotNowMinutes(int minutes);

  /// No description provided for @justEndedRest.
  ///
  /// In zh, this message translates to:
  /// **'你們才剛結束交集，讓回憶沉澱一下吧。'**
  String get justEndedRest;

  /// No description provided for @intro1Title.
  ///
  /// In zh, this message translates to:
  /// **'沒入這座城市'**
  String get intro1Title;

  /// No description provided for @intro1Body.
  ///
  /// In zh, this message translates to:
  /// **'拋開繁雜的社交標籤，在極簡的暗黑畫布上，只留下你最真實的情緒與座標。'**
  String get intro1Body;

  /// No description provided for @intro2Title.
  ///
  /// In zh, this message translates to:
  /// **'片刻的交集'**
  String get intro2Title;

  /// No description provided for @intro2Body.
  ///
  /// In zh, this message translates to:
  /// **'看見附近浮動的心情氣泡？輕輕敲門，與擦肩而過的人產生一期一會的對話。'**
  String get intro2Body;

  /// No description provided for @intro3Title.
  ///
  /// In zh, this message translates to:
  /// **'城市的節奏'**
  String get intro3Title;

  /// No description provided for @intro3Body.
  ///
  /// In zh, this message translates to:
  /// **'我們在意你的感受。發送敲門後請靜待回音，若無緣交集，300 秒後氣泡將悄悄消散。'**
  String get intro3Body;

  /// No description provided for @intro4Title.
  ///
  /// In zh, this message translates to:
  /// **'溫柔的距離'**
  String get intro4Title;

  /// No description provided for @intro4Body.
  ///
  /// In zh, this message translates to:
  /// **'不想被打擾？點擊婉拒或封鎖。專屬的冷卻系統會為你隔絕喧囂，還你安靜的角落。'**
  String get intro4Body;

  /// No description provided for @intro5Title.
  ///
  /// In zh, this message translates to:
  /// **'準備好相遇了嗎？'**
  String get intro5Title;

  /// No description provided for @intro5Body.
  ///
  /// In zh, this message translates to:
  /// **'閉上眼睛，感受手機的震動與心跳。現在，寫下你此刻的心情，在這裡打卡，走進城市低語。'**
  String get intro5Body;

  /// No description provided for @intro6Title.
  ///
  /// In zh, this message translates to:
  /// **'寫給未來的自己'**
  String get intro6Title;

  /// No description provided for @intro6Body.
  ///
  /// In zh, this message translates to:
  /// **'把一句話留在此刻的地方，寄給一個月或一年後的自己。等你回到這裡，它才會為你打開。'**
  String get intro6Body;

  /// No description provided for @intro7Title.
  ///
  /// In zh, this message translates to:
  /// **'今晚，一起發光'**
  String get intro7Title;

  /// No description provided for @intro7Body.
  ///
  /// In zh, this message translates to:
  /// **'開一場集會，用一個表情符號當暗號。把它加進稱呼的人，會收到你的公告，一起點亮同一片街區。'**
  String get intro7Body;

  /// No description provided for @intro8Title.
  ///
  /// In zh, this message translates to:
  /// **'平行宇宙'**
  String get intro8Title;

  /// No description provided for @intro8Body.
  ///
  /// In zh, this message translates to:
  /// **'點一下地球，台灣的城市與東京、首爾、吉隆坡重疊在一起。看見遠方此刻的心情，一樣可以敲門聊天，點一下就翻譯。'**
  String get intro8Body;

  /// No description provided for @loadingImage.
  ///
  /// In zh, this message translates to:
  /// **'等待載入高清圖片...'**
  String get loadingImage;

  /// No description provided for @startExploring.
  ///
  /// In zh, this message translates to:
  /// **'開始探索'**
  String get startExploring;

  /// No description provided for @nextPage.
  ///
  /// In zh, this message translates to:
  /// **'下一頁'**
  String get nextPage;

  /// No description provided for @feedbackSubject.
  ///
  /// In zh, this message translates to:
  /// **'城市低語 意見回報'**
  String get feedbackSubject;

  /// No description provided for @feedbackTitle.
  ///
  /// In zh, this message translates to:
  /// **'意見回饋'**
  String get feedbackTitle;

  /// No description provided for @feedbackSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'直接在 App 裡告訴我們'**
  String get feedbackSubtitle;

  /// No description provided for @feedbackIntro.
  ///
  /// In zh, this message translates to:
  /// **'建議、問題或安全疑慮都可以寫，送出後只有城市低語團隊看得到。'**
  String get feedbackIntro;

  /// No description provided for @feedbackKindIdea.
  ///
  /// In zh, this message translates to:
  /// **'建議'**
  String get feedbackKindIdea;

  /// No description provided for @feedbackKindBug.
  ///
  /// In zh, this message translates to:
  /// **'問題回報'**
  String get feedbackKindBug;

  /// No description provided for @feedbackKindSafety.
  ///
  /// In zh, this message translates to:
  /// **'安全疑慮'**
  String get feedbackKindSafety;

  /// No description provided for @feedbackKindOther.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get feedbackKindOther;

  /// No description provided for @feedbackHint.
  ///
  /// In zh, this message translates to:
  /// **'想跟我們說什麼？'**
  String get feedbackHint;

  /// No description provided for @feedbackSend.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get feedbackSend;

  /// No description provided for @feedbackThanks.
  ///
  /// In zh, this message translates to:
  /// **'謝謝你，我們收到了。'**
  String get feedbackThanks;

  /// No description provided for @feedbackNotSent.
  ///
  /// In zh, this message translates to:
  /// **'沒有送出，請稍後再試。'**
  String get feedbackNotSent;

  /// No description provided for @feedbackEmpty.
  ///
  /// In zh, this message translates to:
  /// **'請先寫一點內容。'**
  String get feedbackEmpty;

  /// No description provided for @loginNeedMood.
  ///
  /// In zh, this message translates to:
  /// **'請留下你此刻的心情，再沒入城市。'**
  String get loginNeedMood;

  /// No description provided for @loginNeedAgree.
  ///
  /// In zh, this message translates to:
  /// **'請先閱讀並勾選同意使用條款與隱私權政策。'**
  String get loginNeedAgree;

  /// No description provided for @loginCantConnect.
  ///
  /// In zh, this message translates to:
  /// **'無法連上城市，請檢查網路後再試一次。'**
  String get loginCantConnect;

  /// No description provided for @ageQuestion.
  ///
  /// In zh, this message translates to:
  /// **'請問你已年滿 18 歲了嗎？'**
  String get ageQuestion;

  /// No description provided for @ageReason.
  ///
  /// In zh, this message translates to:
  /// **'城市低語會與附近的陌生人互動，僅限 18 歲以上使用。'**
  String get ageReason;

  /// No description provided for @ageUnder.
  ///
  /// In zh, this message translates to:
  /// **'未滿 18 歲'**
  String get ageUnder;

  /// No description provided for @ageOver.
  ///
  /// In zh, this message translates to:
  /// **'已滿 18 歲'**
  String get ageOver;

  /// No description provided for @loginTitle1.
  ///
  /// In zh, this message translates to:
  /// **'準備好'**
  String get loginTitle1;

  /// No description provided for @loginTitle2.
  ///
  /// In zh, this message translates to:
  /// **'相遇了嗎？'**
  String get loginTitle2;

  /// No description provided for @loginLead.
  ///
  /// In zh, this message translates to:
  /// **'閉上眼睛，感受手機的震動與心跳。\n現在，寫下你此刻的心情，走進城市低語。'**
  String get loginLead;

  /// No description provided for @loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'此時此刻，你想對城市說什麼？'**
  String get loginPrompt;

  /// No description provided for @loginHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：喝了一杯好咖啡😊'**
  String get loginHint;

  /// No description provided for @enterCity.
  ///
  /// In zh, this message translates to:
  /// **'走進城市低語'**
  String get enterCity;

  /// No description provided for @agreeSemantic.
  ///
  /// In zh, this message translates to:
  /// **'我已閱讀並同意使用條款與隱私權政策'**
  String get agreeSemantic;

  /// No description provided for @agreePrefix.
  ///
  /// In zh, this message translates to:
  /// **'我已閱讀及同意'**
  String get agreePrefix;

  /// No description provided for @termsLink.
  ///
  /// In zh, this message translates to:
  /// **'《使用條款》'**
  String get termsLink;

  /// No description provided for @agreeAnd.
  ///
  /// In zh, this message translates to:
  /// **'與'**
  String get agreeAnd;

  /// No description provided for @privacyLink.
  ///
  /// In zh, this message translates to:
  /// **'《隱私權政策》'**
  String get privacyLink;

  /// No description provided for @agreeSuffix.
  ///
  /// In zh, this message translates to:
  /// **'。城市低語對騷擾、色情與仇恨等不當內容零容忍，違者將被移出城市。'**
  String get agreeSuffix;

  /// No description provided for @under18Title.
  ///
  /// In zh, this message translates to:
  /// **'城市低語僅限 18 歲以上使用'**
  String get under18Title;

  /// No description provided for @under18Body.
  ///
  /// In zh, this message translates to:
  /// **'謝謝你的誠實。這座城市會與陌生人互動，等你滿 18 歲，我們再見。'**
  String get under18Body;

  /// No description provided for @clearMoodTrail.
  ///
  /// In zh, this message translates to:
  /// **'清除心情軌跡'**
  String get clearMoodTrail;

  /// No description provided for @clearMoodTrailBody.
  ///
  /// In zh, this message translates to:
  /// **'這支手機上的所有心情軌跡都會刪除，無法復原。'**
  String get clearMoodTrailBody;

  /// No description provided for @clear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get clear;

  /// No description provided for @monthDay.
  ///
  /// In zh, this message translates to:
  /// **'{month} 月 {day} 日'**
  String monthDay(int month, int day);

  /// No description provided for @moodTrailLocalOnly.
  ///
  /// In zh, this message translates to:
  /// **'只存在你的手機上，不會上傳到任何地方。'**
  String get moodTrailLocalOnly;

  /// No description provided for @moodTrailEmpty.
  ///
  /// In zh, this message translates to:
  /// **'這週還沒有心情軌跡。每次寫下心情、或走到新的地方，這裡都會多一道光。'**
  String get moodTrailEmpty;

  /// No description provided for @thisWeekYou.
  ///
  /// In zh, this message translates to:
  /// **'這週的你'**
  String get thisWeekYou;

  /// No description provided for @topMoodPrefix.
  ///
  /// In zh, this message translates to:
  /// **'最常感到「'**
  String get topMoodPrefix;

  /// No description provided for @topMoodSuffix.
  ///
  /// In zh, this message translates to:
  /// **'」，共 {count} 次'**
  String topMoodSuffix(int count);

  /// No description provided for @weekPlacesMoods.
  ///
  /// In zh, this message translates to:
  /// **'在 {places} 個不同的地方，留下了 {total} 道心情'**
  String weekPlacesMoods(int places, int total);

  /// No description provided for @recordMoodTrail.
  ///
  /// In zh, this message translates to:
  /// **'記錄我的心情軌跡'**
  String get recordMoodTrail;

  /// No description provided for @recordMoodTrailOff.
  ///
  /// In zh, this message translates to:
  /// **'關閉後不再記錄新的軌跡'**
  String get recordMoodTrailOff;

  /// No description provided for @nightly1.
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市在想什麼？'**
  String get nightly1;

  /// No description provided for @nightly2.
  ///
  /// In zh, this message translates to:
  /// **'有人在附近，正寫下此刻的心情。'**
  String get nightly2;

  /// No description provided for @nightly3.
  ///
  /// In zh, this message translates to:
  /// **'夜色剛好，留一句話給這座城市吧。'**
  String get nightly3;

  /// No description provided for @nightly4.
  ///
  /// In zh, this message translates to:
  /// **'今天過得怎麼樣？你的心情會在城市裡發光。'**
  String get nightly4;

  /// No description provided for @nightly5.
  ///
  /// In zh, this message translates to:
  /// **'街燈亮了，附近的人也還醒著。'**
  String get nightly5;

  /// No description provided for @nightly6.
  ///
  /// In zh, this message translates to:
  /// **'給今天一個結尾：此刻的你，是什麼心情？'**
  String get nightly6;

  /// No description provided for @nightly7.
  ///
  /// In zh, this message translates to:
  /// **'今晚，誰會和你擦肩而過？'**
  String get nightly7;

  /// No description provided for @nightlyChannel.
  ///
  /// In zh, this message translates to:
  /// **'每晚提醒'**
  String get nightlyChannel;

  /// No description provided for @nightlyChannelDesc.
  ///
  /// In zh, this message translates to:
  /// **'每晚一則溫和的提醒，可在 App 設定中關閉'**
  String get nightlyChannelDesc;

  /// No description provided for @reasonHarassment.
  ///
  /// In zh, this message translates to:
  /// **'騷擾或霸凌'**
  String get reasonHarassment;

  /// No description provided for @reasonSexual.
  ///
  /// In zh, this message translates to:
  /// **'色情或性暗示'**
  String get reasonSexual;

  /// No description provided for @reasonScam.
  ///
  /// In zh, this message translates to:
  /// **'詐騙或廣告'**
  String get reasonScam;

  /// No description provided for @reasonHate.
  ///
  /// In zh, this message translates to:
  /// **'仇恨或暴力言論'**
  String get reasonHate;

  /// No description provided for @reasonImpersonation.
  ///
  /// In zh, this message translates to:
  /// **'冒充他人'**
  String get reasonImpersonation;

  /// No description provided for @reasonOther.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get reasonOther;

  /// No description provided for @reportReceived.
  ///
  /// In zh, this message translates to:
  /// **'已收到檢舉，已從你的畫面移除。我們會在 24 小時內處理。'**
  String get reportReceived;

  /// No description provided for @reportNotSent.
  ///
  /// In zh, this message translates to:
  /// **'檢舉沒有送出，請檢查網路後再試一次。'**
  String get reportNotSent;

  /// No description provided for @reportTarget.
  ///
  /// In zh, this message translates to:
  /// **'檢舉 {target}'**
  String reportTarget(String target);

  /// No description provided for @reportPrivate.
  ///
  /// In zh, this message translates to:
  /// **'你的檢舉不會讓對方知道。請選擇原因：'**
  String get reportPrivate;

  /// No description provided for @reportDetails.
  ///
  /// In zh, this message translates to:
  /// **'補充說明（選填）'**
  String get reportDetails;

  /// No description provided for @reportWhatHappened.
  ///
  /// In zh, this message translates to:
  /// **'發生了什麼事？'**
  String get reportWhatHappened;

  /// No description provided for @sendReport.
  ///
  /// In zh, this message translates to:
  /// **'送出檢舉'**
  String get sendReport;

  /// No description provided for @alsoBlock.
  ///
  /// In zh, this message translates to:
  /// **'同時封鎖對方，雙方將從彼此的城市中消失'**
  String get alsoBlock;

  /// No description provided for @aYearAgo.
  ///
  /// In zh, this message translates to:
  /// **'一年前'**
  String get aYearAgo;

  /// No description provided for @aMonthAgo.
  ///
  /// In zh, this message translates to:
  /// **'一個月前'**
  String get aMonthAgo;

  /// No description provided for @timeWhisperUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'低語穿越暫時無法使用，請稍後再試。'**
  String get timeWhisperUnavailable;

  /// No description provided for @timeWhisperYouSaid.
  ///
  /// In zh, this message translates to:
  /// **'{ago}的你，在這裡說'**
  String timeWhisperYouSaid(String ago);

  /// No description provided for @writtenOn.
  ///
  /// In zh, this message translates to:
  /// **'寫於 {date}'**
  String writtenOn(String date);

  /// No description provided for @timeWhisperOnce.
  ///
  /// In zh, this message translates to:
  /// **'這封信只會出現這一次。'**
  String get timeWhisperOnce;

  /// No description provided for @keepInHeart.
  ///
  /// In zh, this message translates to:
  /// **'收進心裡'**
  String get keepInHeart;

  /// No description provided for @unsealsOn.
  ///
  /// In zh, this message translates to:
  /// **'{unlock} 解封 · 寫於 {created}'**
  String unsealsOn(String unlock, String created);

  /// No description provided for @unsealedGoBack.
  ///
  /// In zh, this message translates to:
  /// **'已解封，回到那裡就能打開'**
  String get unsealedGoBack;

  /// No description provided for @unsealedDistance.
  ///
  /// In zh, this message translates to:
  /// **'已解封 · 距離你 {distance}'**
  String unsealedDistance(String distance);

  /// No description provided for @timeWhisperListLead.
  ///
  /// In zh, this message translates to:
  /// **'寫給未來的自己，只有你看得到。時間到了，回到那裡 100 公尺內就會打開；讀過一次就會消失。'**
  String get timeWhisperListLead;

  /// No description provided for @timeWhisperListEmpty.
  ///
  /// In zh, this message translates to:
  /// **'還沒有寫給未來的信。按底部選單的筆記圖示，選「寄給未來的自己」。'**
  String get timeWhisperListEmpty;

  /// No description provided for @readyToOpen.
  ///
  /// In zh, this message translates to:
  /// **'已經可以打開了'**
  String get readyToOpen;

  /// No description provided for @sealed.
  ///
  /// In zh, this message translates to:
  /// **'封存中'**
  String get sealed;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'刪除'**
  String get delete;

  /// No description provided for @within100m.
  ///
  /// In zh, this message translates to:
  /// **'100m 內'**
  String get within100m;

  /// No description provided for @knockWaitingSemantic.
  ///
  /// In zh, this message translates to:
  /// **'正在等待 {name} 回音，剩下 {mm} 分 {ss} 秒'**
  String knockWaitingSemantic(String name, String mm, String ss);

  /// No description provided for @knockWaiting.
  ///
  /// In zh, this message translates to:
  /// **'等待 {name} 回音'**
  String knockWaiting(String name);

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'語言'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟隨手機設定'**
  String get languageSystem;

  /// No description provided for @parallelUniverse.
  ///
  /// In zh, this message translates to:
  /// **'平行宇宙'**
  String get parallelUniverse;

  /// No description provided for @parallelUniverseSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'看見其他城市此刻的心情，也讓他們看見你'**
  String get parallelUniverseSubtitle;

  /// No description provided for @parallelUniverseIntroTitle.
  ///
  /// In zh, this message translates to:
  /// **'進入平行宇宙'**
  String get parallelUniverseIntroTitle;

  /// No description provided for @parallelUniverseIntroBody.
  ///
  /// In zh, this message translates to:
  /// **'開啟後，對應城市裡此刻開著 App 的人都會疊到你的雷達上，他們也都看得到你。台灣的城市對應到國外的城市（例如東京、首爾、吉隆坡），國外的城市對應到台灣。\n\n兩邊以各自的中心點（中央車站，沒有的話是市政府）對齊：你離中心點多遠、往哪個方向，在對方的城市就出現在同樣的地方，而且模糊到約 500 公尺，沒有人看得到你的真實位置或距離。一樣可以送微光、敲門和聊天，隨時可以關閉。低語和集會只留在當地。'**
  String get parallelUniverseIntroBody;

  /// No description provided for @parallelUniverseEnter.
  ///
  /// In zh, this message translates to:
  /// **'進入'**
  String get parallelUniverseEnter;

  /// No description provided for @parallelUniverseNoCity.
  ///
  /// In zh, this message translates to:
  /// **'你所在的地方還沒有平行宇宙'**
  String get parallelUniverseNoCity;

  /// No description provided for @parallelFrom.
  ///
  /// In zh, this message translates to:
  /// **'平行宇宙 · {city}'**
  String parallelFrom(String city);

  /// No description provided for @parallelPersonBody.
  ///
  /// In zh, this message translates to:
  /// **'這個人在{city}，不在你身邊。位置是投影過來的，不代表真實距離。'**
  String parallelPersonBody(String city);

  /// No description provided for @labelHost.
  ///
  /// In zh, this message translates to:
  /// **'主持'**
  String get labelHost;

  /// No description provided for @labelDemo.
  ///
  /// In zh, this message translates to:
  /// **'示範'**
  String get labelDemo;

  /// No description provided for @labelResting.
  ///
  /// In zh, this message translates to:
  /// **'休息中'**
  String get labelResting;

  /// No description provided for @cityTaipei.
  ///
  /// In zh, this message translates to:
  /// **'台北'**
  String get cityTaipei;

  /// No description provided for @cityTaichung.
  ///
  /// In zh, this message translates to:
  /// **'台中'**
  String get cityTaichung;

  /// No description provided for @cityKaohsiung.
  ///
  /// In zh, this message translates to:
  /// **'高雄'**
  String get cityKaohsiung;

  /// No description provided for @cityTokyo.
  ///
  /// In zh, this message translates to:
  /// **'東京'**
  String get cityTokyo;

  /// No description provided for @cityOsaka.
  ///
  /// In zh, this message translates to:
  /// **'大阪'**
  String get cityOsaka;

  /// No description provided for @citySeoul.
  ///
  /// In zh, this message translates to:
  /// **'首爾'**
  String get citySeoul;

  /// No description provided for @cityBusan.
  ///
  /// In zh, this message translates to:
  /// **'釜山'**
  String get cityBusan;

  /// No description provided for @cityHongkong.
  ///
  /// In zh, this message translates to:
  /// **'香港'**
  String get cityHongkong;

  /// No description provided for @cityMacau.
  ///
  /// In zh, this message translates to:
  /// **'澳門'**
  String get cityMacau;

  /// No description provided for @citySingapore.
  ///
  /// In zh, this message translates to:
  /// **'新加坡'**
  String get citySingapore;

  /// No description provided for @cityKualalumpur.
  ///
  /// In zh, this message translates to:
  /// **'吉隆坡'**
  String get cityKualalumpur;

  /// No description provided for @cityJakarta.
  ///
  /// In zh, this message translates to:
  /// **'雅加達'**
  String get cityJakarta;

  /// No description provided for @cityHochiminh.
  ///
  /// In zh, this message translates to:
  /// **'胡志明市'**
  String get cityHochiminh;

  /// No description provided for @cityHanoi.
  ///
  /// In zh, this message translates to:
  /// **'河內'**
  String get cityHanoi;

  /// No description provided for @translateTap.
  ///
  /// In zh, this message translates to:
  /// **'點一下翻譯'**
  String get translateTap;

  /// No description provided for @translateShowOriginal.
  ///
  /// In zh, this message translates to:
  /// **'已翻譯 · 點一下看原文'**
  String get translateShowOriginal;

  /// No description provided for @translating.
  ///
  /// In zh, this message translates to:
  /// **'翻譯中…'**
  String get translating;

  /// No description provided for @translateFailed.
  ///
  /// In zh, this message translates to:
  /// **'翻譯失敗，請稍後再試'**
  String get translateFailed;

  /// No description provided for @translateDownloadTitle.
  ///
  /// In zh, this message translates to:
  /// **'下載翻譯模型'**
  String get translateDownloadTitle;

  /// No description provided for @translateDownloadBody.
  ///
  /// In zh, this message translates to:
  /// **'第一次翻譯這種語言，需要下載翻譯模型（每種語言約 30 MB，只需一次）。\n\n翻譯完全在你的手機上進行，訊息不會上傳。'**
  String get translateDownloadBody;

  /// No description provided for @translateDownload.
  ///
  /// In zh, this message translates to:
  /// **'下載'**
  String get translateDownload;

  /// No description provided for @placeHint.
  ///
  /// In zh, this message translates to:
  /// **'附近有一盞心情據點的燈 · {name}'**
  String placeHint(String name);

  /// No description provided for @placeOpenUntil.
  ///
  /// In zh, this message translates to:
  /// **'營業到 {time}'**
  String placeOpenUntil(String time);

  /// No description provided for @placeLampLabel.
  ///
  /// In zh, this message translates to:
  /// **'心情據點：{name}，{hours}'**
  String placeLampLabel(String name, String hours);

  /// No description provided for @placeWrongData.
  ///
  /// In zh, this message translates to:
  /// **'資料有誤？'**
  String get placeWrongData;

  /// No description provided for @placeReportSubject.
  ///
  /// In zh, this message translates to:
  /// **'心情據點資料有誤：{name}'**
  String placeReportSubject(String name);

  /// No description provided for @placeHintsSetting.
  ///
  /// In zh, this message translates to:
  /// **'心情據點提示'**
  String get placeHintsSetting;

  /// No description provided for @placeHintsSettingSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'經過營業中的心情據點時，在 App 裡輕聲提示（不推播）'**
  String get placeHintsSettingSubtitle;

  /// No description provided for @guideS16Title.
  ///
  /// In zh, this message translates to:
  /// **'10. 心情據點'**
  String get guideS16Title;

  /// No description provided for @guideS16L1.
  ///
  /// In zh, this message translates to:
  /// **'心情據點是合作的獨立咖啡店。你打卡後，走到營業中的店門口 150 公尺內，雷達上會浮現一盞慢慢呼吸的小燈；走遠了就熄掉。'**
  String get guideS16L1;

  /// No description provided for @guideS16L2.
  ///
  /// In zh, this message translates to:
  /// **'點小燈打開據點名片：店裡的夜景、今天營業到幾點、一句店家的心情故事（點一下翻譯）、地址與電話，按「走路過去」用手機的地圖 App 導航。今天打開過的燈會變成靜止的柔光。'**
  String get guideS16L2;

  /// No description provided for @guideS16L3.
  ///
  /// In zh, this message translates to:
  /// **'第一次經過時，上方會浮出一張小卡提示你，不響也不震動；同一家店 7 天內只提示一次，一天最多 2 次。可以在「設定 → 心情據點提示」關掉，燈還是會在。'**
  String get guideS16L3;

  /// No description provided for @guideS16L4.
  ///
  /// In zh, this message translates to:
  /// **'店家清單整份下載到你的手機，是否在附近只在手機上判斷，我們和店家都不會知道你經過哪家店。店家不能付費換取曝光；資料有誤可以在名片下方回報。'**
  String get guideS16L4;

  /// No description provided for @placeGuestbook.
  ///
  /// In zh, this message translates to:
  /// **'店內留言本'**
  String get placeGuestbook;

  /// No description provided for @placeGuestbookLocked.
  ///
  /// In zh, this message translates to:
  /// **'走進店裡（約 {m} 公尺內）就讀得到之前坐在這裡的人留下的話。'**
  String placeGuestbookLocked(int m);

  /// No description provided for @placeGuestbookAbout.
  ///
  /// In zh, this message translates to:
  /// **'只有在店裡的人讀得到。匿名，30 天後消失。'**
  String get placeGuestbookAbout;

  /// No description provided for @placeGuestbookEmpty.
  ///
  /// In zh, this message translates to:
  /// **'還沒有人留言，留下第一句吧。'**
  String get placeGuestbookEmpty;

  /// No description provided for @placeGuestbookWrite.
  ///
  /// In zh, this message translates to:
  /// **'留一句話'**
  String get placeGuestbookWrite;

  /// No description provided for @placeGuestbookHint.
  ///
  /// In zh, this message translates to:
  /// **'給下一個坐在這裡的人…'**
  String get placeGuestbookHint;

  /// No description provided for @placeGuestbookSent.
  ///
  /// In zh, this message translates to:
  /// **'留好了，下一個坐在這裡的人會讀到。'**
  String get placeGuestbookSent;

  /// No description provided for @placeGuestbookUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'留言本暫時無法使用，請稍後再試。'**
  String get placeGuestbookUnavailable;

  /// No description provided for @placeNoteMine.
  ///
  /// In zh, this message translates to:
  /// **'你的留言'**
  String get placeNoteMine;

  /// No description provided for @withdrawPlaceNote.
  ///
  /// In zh, this message translates to:
  /// **'收回這則留言'**
  String get withdrawPlaceNote;

  /// No description provided for @reportPlaceNote.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這則留言'**
  String get reportPlaceNote;

  /// No description provided for @thisPlaceNote.
  ///
  /// In zh, this message translates to:
  /// **'這則留言'**
  String get thisPlaceNote;

  /// No description provided for @guideS16L5.
  ///
  /// In zh, this message translates to:
  /// **'店內留言本：人在店裡（約 40 公尺內）打開名片，就讀得到之前坐在這裡的人留下的話，也可以留一句給下一個人。留言匿名、30 天後消失，同一家店一天可以留一則，點一下可以翻譯，不舒服的可以檢舉。打開留言本時，手機會把位置送到伺服器確認你在店裡，伺服器不保存。'**
  String get guideS16L5;

  /// No description provided for @quantumWorld.
  ///
  /// In zh, this message translates to:
  /// **'量子世界'**
  String get quantumWorld;

  /// No description provided for @quantumWorldSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'全世界一個房間，不透露你的位置'**
  String get quantumWorldSubtitle;

  /// No description provided for @quantumIntroTitle.
  ///
  /// In zh, this message translates to:
  /// **'進入量子世界'**
  String get quantumIntroTitle;

  /// No description provided for @quantumIntroBody.
  ///
  /// In zh, this message translates to:
  /// **'全世界此刻在量子世界的人，都在同一個房間裡：以台北 101 為原點排成蜂巢，你會拿到一個席位，例如「Q4-17」，圈數越小越靠近原點。\n\n沒有人看得到你的真實位置。大家看到的是你的席位，固定在你按下「進入」的那一刻，走路也不會移動；想換位置就離開再進入一次。暱稱和心情照舊，一樣可以送微光、敲門和聊天，點一下就翻譯。\n\n在量子世界期間，會暫時離開一般雷達和平行宇宙；離開後回到原本打卡的位置。'**
  String get quantumIntroBody;

  /// No description provided for @quantumEnter.
  ///
  /// In zh, this message translates to:
  /// **'進入'**
  String get quantumEnter;

  /// No description provided for @quantumLeave.
  ///
  /// In zh, this message translates to:
  /// **'離開量子世界'**
  String get quantumLeave;

  /// No description provided for @quantumLeft.
  ///
  /// In zh, this message translates to:
  /// **'你離開了量子世界，回到原本的雷達'**
  String get quantumLeft;

  /// No description provided for @quantumYourSeat.
  ///
  /// In zh, this message translates to:
  /// **'你的席位 {code}'**
  String quantumYourSeat(String code);

  /// No description provided for @quantumSeatHint.
  ///
  /// In zh, this message translates to:
  /// **'第 {ring} 圈 · 圈數越小越靠近 101 原點'**
  String quantumSeatHint(int ring);

  /// No description provided for @quantumOnlineChip.
  ///
  /// In zh, this message translates to:
  /// **'此刻 {count} 人'**
  String quantumOnlineChip(int count);

  /// No description provided for @quantumOnlineTitle.
  ///
  /// In zh, this message translates to:
  /// **'此刻共有 {count} 人在量子世界'**
  String quantumOnlineTitle(int count);

  /// No description provided for @quantumRegionTw.
  ///
  /// In zh, this message translates to:
  /// **'台灣'**
  String get quantumRegionTw;

  /// No description provided for @quantumRegionJp.
  ///
  /// In zh, this message translates to:
  /// **'日本'**
  String get quantumRegionJp;

  /// No description provided for @quantumRegionKr.
  ///
  /// In zh, this message translates to:
  /// **'韓國'**
  String get quantumRegionKr;

  /// No description provided for @quantumRegionHkmo.
  ///
  /// In zh, this message translates to:
  /// **'港澳'**
  String get quantumRegionHkmo;

  /// No description provided for @quantumRegionSea.
  ///
  /// In zh, this message translates to:
  /// **'東南亞'**
  String get quantumRegionSea;

  /// No description provided for @quantumRegionOther.
  ///
  /// In zh, this message translates to:
  /// **'其他地區'**
  String get quantumRegionOther;

  /// No description provided for @quantumQuiet.
  ///
  /// In zh, this message translates to:
  /// **'量子寧靜'**
  String get quantumQuiet;

  /// No description provided for @quantumQuietSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'只看世界：別人不能敲你的門，仍然收得到微光'**
  String get quantumQuietSubtitle;

  /// No description provided for @quantumQuietTarget.
  ///
  /// In zh, this message translates to:
  /// **'對方開啟了量子寧靜，現在只能送微光'**
  String get quantumQuietTarget;

  /// No description provided for @quantumClosedRegion.
  ///
  /// In zh, this message translates to:
  /// **'你所在的地區沒有開放量子世界'**
  String get quantumClosedRegion;

  /// No description provided for @quantumLeftClosed.
  ///
  /// In zh, this message translates to:
  /// **'你進入了未開放量子世界的地區，已自動離開'**
  String get quantumLeftClosed;

  /// No description provided for @quantumSeatExpired.
  ///
  /// In zh, this message translates to:
  /// **'你離開太久，席位已經釋放，回到原本的雷達'**
  String get quantumSeatExpired;

  /// No description provided for @quantumUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'量子世界暫時進不去，請稍後再試'**
  String get quantumUnavailable;

  /// No description provided for @quantumPersonBody.
  ///
  /// In zh, this message translates to:
  /// **'這個人在量子世界的席位 {code}。量子世界裡看不到任何人的真實位置。'**
  String quantumPersonBody(String code);

  /// No description provided for @quantumChatTag.
  ///
  /// In zh, this message translates to:
  /// **'量子世界・{code}'**
  String quantumChatTag(String code);

  /// No description provided for @guideS17Title.
  ///
  /// In zh, this message translates to:
  /// **'13. 量子世界'**
  String get guideS17Title;

  /// No description provided for @guideS17L1.
  ///
  /// In zh, this message translates to:
  /// **'點雷達右上角的蜂巢圖示（平行宇宙下方），看完說明後按「進入」。每次進入都要自己按，就像打卡；每次打開 App 都從一般雷達開始。'**
  String get guideS17L1;

  /// No description provided for @guideS17L2.
  ///
  /// In zh, this message translates to:
  /// **'全世界在量子世界的人都在同一個房間：以台北 101 為原點排成蜂巢，相鄰席位相距 100 公尺。你會拿到一個席位代號，例如「Q4-17」（第 4 圈第 17 號），圈數越小越靠近原點。入場時先補別人離開的空位；第 1～3 圈保留給集會主持人。'**
  String get guideS17L2;

  /// No description provided for @guideS17L3.
  ///
  /// In zh, this message translates to:
  /// **'沒有人看得到你的真實位置：大家看到的是你的席位。每次按下「進入」就是一次打卡，席位固定在那一刻，走路不會移動；想換位置就離開再進入。中國大陸不開放量子世界。'**
  String get guideS17L3;

  /// No description provided for @guideS17L4.
  ///
  /// In zh, this message translates to:
  /// **'暱稱和心情照舊，一樣可以送微光、敲門和聊天，點一下就翻譯。兩指縮小可以看到整個蜂巢，遠處的人會變成光點。點左上角的席位代號，可以看在線人數、開啟「量子寧靜」（別人不能敲門，仍然收得到微光），或離開。'**
  String get guideS17L4;

  /// No description provided for @guideS17L5.
  ///
  /// In zh, this message translates to:
  /// **'量子世界裡沒有低語、低語穿越、心情據點、城市燈塔與集會。進入期間會暫時離開一般雷達和平行宇宙；離開時你的氣泡化成光點散掉，回到原本打卡的位置。App 關掉或斷線超過 3 分鐘，席位就會釋放。'**
  String get guideS17L5;

  /// No description provided for @quantumChimeCountdown.
  ///
  /// In zh, this message translates to:
  /// **'{seconds} 秒後整點報時'**
  String quantumChimeCountdown(int seconds);

  /// No description provided for @quantumChimeLookOrigin.
  ///
  /// In zh, this message translates to:
  /// **'大家都在看 101 原點'**
  String get quantumChimeLookOrigin;

  /// No description provided for @quantumChimeLook.
  ///
  /// In zh, this message translates to:
  /// **'看原點'**
  String get quantumChimeLook;

  /// No description provided for @quantumChimeNow.
  ///
  /// In zh, this message translates to:
  /// **'量子中心 {hour} 點報時'**
  String quantumChimeNow(int hour);

  /// No description provided for @quantumChimeSend.
  ///
  /// In zh, this message translates to:
  /// **'送出報時微光'**
  String get quantumChimeSend;

  /// No description provided for @quantumChimeSent.
  ///
  /// In zh, this message translates to:
  /// **'你的微光飛向原點'**
  String get quantumChimeSent;

  /// No description provided for @quantumChimeWatched.
  ///
  /// In zh, this message translates to:
  /// **'這次報時，有 {n} 人一起看'**
  String quantumChimeWatched(int n);

  /// No description provided for @quantumChimeReminder.
  ///
  /// In zh, this message translates to:
  /// **'整點報時提醒'**
  String get quantumChimeReminder;

  /// No description provided for @quantumChimeReminderSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'整點前提醒你到 101 原點看報時'**
  String get quantumChimeReminderSubtitle;

  /// No description provided for @quantumChimeNotifyBody.
  ///
  /// In zh, this message translates to:
  /// **'整點報時快開始了，到 101 原點一起看'**
  String get quantumChimeNotifyBody;

  /// No description provided for @quantumChimeChannel.
  ///
  /// In zh, this message translates to:
  /// **'整點報時'**
  String get quantumChimeChannel;

  /// No description provided for @quantumChimeChannelDesc.
  ///
  /// In zh, this message translates to:
  /// **'量子世界的整點報時提醒'**
  String get quantumChimeChannelDesc;

  /// No description provided for @quantumEntangleInvite.
  ///
  /// In zh, this message translates to:
  /// **'邀請量子糾纏'**
  String get quantumEntangleInvite;

  /// No description provided for @quantumEntangleInvited.
  ///
  /// In zh, this message translates to:
  /// **'已邀請 {name} 糾纏'**
  String quantumEntangleInvited(String name);

  /// No description provided for @quantumEntangleAskTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子糾纏'**
  String get quantumEntangleAskTitle;

  /// No description provided for @quantumEntangleAskBody.
  ///
  /// In zh, this message translates to:
  /// **'{name}（{code}）想和你量子糾纏。糾纏後，兩顆氣泡之間會有一道光線，不管相隔多遠都看得到；任何一方離開，光線就會塌縮。不留紀錄。'**
  String quantumEntangleAskBody(String name, String code);

  /// No description provided for @quantumEntangleAccept.
  ///
  /// In zh, this message translates to:
  /// **'糾纏'**
  String get quantumEntangleAccept;

  /// No description provided for @quantumEntangled.
  ///
  /// In zh, this message translates to:
  /// **'你和 {name} 糾纏了'**
  String quantumEntangled(String name);

  /// No description provided for @quantumEntangleCollapsed.
  ///
  /// In zh, this message translates to:
  /// **'與 {name} 的糾纏已塌縮'**
  String quantumEntangleCollapsed(String name);

  /// No description provided for @quantumEntangleCut.
  ///
  /// In zh, this message translates to:
  /// **'解除糾纏'**
  String get quantumEntangleCut;

  /// No description provided for @quantumEntangleFull.
  ///
  /// In zh, this message translates to:
  /// **'你已經和 3 個人糾纏了'**
  String get quantumEntangleFull;

  /// No description provided for @quantumEntangleTheirFull.
  ///
  /// In zh, this message translates to:
  /// **'對方已經和 3 個人糾纏了'**
  String get quantumEntangleTheirFull;

  /// No description provided for @quantumEntangleGone.
  ///
  /// In zh, this message translates to:
  /// **'對方已經離開量子世界'**
  String get quantumEntangleGone;

  /// No description provided for @quantumEntangleExpired.
  ///
  /// In zh, this message translates to:
  /// **'邀請已經過期'**
  String get quantumEntangleExpired;

  /// No description provided for @quantumEntangledTitle.
  ///
  /// In zh, this message translates to:
  /// **'糾纏中'**
  String get quantumEntangledTitle;

  /// No description provided for @quantumTunnel.
  ///
  /// In zh, this message translates to:
  /// **'量子穿隧'**
  String get quantumTunnel;

  /// No description provided for @quantumTunnelSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'跳到蜂巢裡隨機一個空席位，換一群鄰居。每次入場可以用一次。'**
  String get quantumTunnelSubtitle;

  /// No description provided for @quantumTunnelUsed.
  ///
  /// In zh, this message translates to:
  /// **'這次入場已經穿隧過了'**
  String get quantumTunnelUsed;

  /// No description provided for @quantumTunnelDone.
  ///
  /// In zh, this message translates to:
  /// **'穿隧到 {code}'**
  String quantumTunnelDone(String code);

  /// No description provided for @quantumShowTime.
  ///
  /// In zh, this message translates to:
  /// **'顯示我的當地時間'**
  String get quantumShowTime;

  /// No description provided for @quantumShowTimeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'別人長按你的氣泡時看得到；關閉時只顯示晝夜色調'**
  String get quantumShowTimeSubtitle;

  /// No description provided for @quantumLocalTime.
  ///
  /// In zh, this message translates to:
  /// **'當地 {time}・{part}'**
  String quantumLocalTime(String time, String part);

  /// No description provided for @quantumDawn.
  ///
  /// In zh, this message translates to:
  /// **'清晨'**
  String get quantumDawn;

  /// No description provided for @quantumDay.
  ///
  /// In zh, this message translates to:
  /// **'白天'**
  String get quantumDay;

  /// No description provided for @quantumDusk.
  ///
  /// In zh, this message translates to:
  /// **'黃昏'**
  String get quantumDusk;

  /// No description provided for @quantumNight.
  ///
  /// In zh, this message translates to:
  /// **'深夜'**
  String get quantumNight;

  /// No description provided for @quantumTopicsTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子同頻'**
  String get quantumTopicsTitle;

  /// No description provided for @quantumTopicsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'選最多 3 個主題，顯示在你的氣泡下方'**
  String get quantumTopicsSubtitle;

  /// No description provided for @quantumTopicMusic.
  ///
  /// In zh, this message translates to:
  /// **'音樂'**
  String get quantumTopicMusic;

  /// No description provided for @quantumTopicMovies.
  ///
  /// In zh, this message translates to:
  /// **'電影'**
  String get quantumTopicMovies;

  /// No description provided for @quantumTopicTech.
  ///
  /// In zh, this message translates to:
  /// **'科技'**
  String get quantumTopicTech;

  /// No description provided for @quantumTopicWalks.
  ///
  /// In zh, this message translates to:
  /// **'散步'**
  String get quantumTopicWalks;

  /// No description provided for @quantumTopicFood.
  ///
  /// In zh, this message translates to:
  /// **'美食'**
  String get quantumTopicFood;

  /// No description provided for @quantumTopicTravel.
  ///
  /// In zh, this message translates to:
  /// **'旅行'**
  String get quantumTopicTravel;

  /// No description provided for @quantumTopicReading.
  ///
  /// In zh, this message translates to:
  /// **'閱讀'**
  String get quantumTopicReading;

  /// No description provided for @quantumTopicSports.
  ///
  /// In zh, this message translates to:
  /// **'運動'**
  String get quantumTopicSports;

  /// No description provided for @quantumTopicsCommon.
  ///
  /// In zh, this message translates to:
  /// **'你們都喜歡：{topics}'**
  String quantumTopicsCommon(String topics);

  /// No description provided for @quantumSignalsTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子訊號'**
  String get quantumSignalsTitle;

  /// No description provided for @quantumSignalReceived.
  ///
  /// In zh, this message translates to:
  /// **'{name} 傳來一個訊號'**
  String quantumSignalReceived(String name);

  /// No description provided for @quantumSignalWait.
  ///
  /// In zh, this message translates to:
  /// **'剛送過了，等一下再送'**
  String get quantumSignalWait;

  /// No description provided for @quantumResonance.
  ///
  /// In zh, this message translates to:
  /// **'你和 {name} 產生了共振'**
  String quantumResonance(String name);

  /// No description provided for @guideS17L6.
  ///
  /// In zh, this message translates to:
  /// **'整點報時：每個整點，101 光柱前 1 分鐘開始變亮，整點時光之使者繞原點一圈、敲出量子中心時間的鐘聲（0 點 24 聲），最後一道光波擴散到整個蜂巢。報時時點一下「送出報時微光」，一起看的人越多光越盛。「整點報時提醒」預設打開，可以在面板裡關掉。'**
  String get guideS17L6;

  /// No description provided for @guideS17L7.
  ///
  /// In zh, this message translates to:
  /// **'聊過天的人可以邀請「量子糾纏」：兩顆氣泡之間會有一道光線，不管多遠都看得到，任何一方離開就塌縮，每人最多同時糾纏 3 人。「量子穿隧」每次入場可以用一次，跳到隨機一個空席位、換一群鄰居。'**
  String get guideS17L7;

  /// No description provided for @guideS17L8.
  ///
  /// In zh, this message translates to:
  /// **'每顆氣泡帶著主人當地時間的色調：清晨淡金、白天亮白、黃昏橘紫、深夜深藍；開啟「顯示我的當地時間」後，長按氣泡看得到時間。24 小時內互送微光會產生「量子共振」；長按氣泡可以送 👋 ☕ 🌙 🎵 🌧️ ✨ 量子訊號；在面板選最多 3 個「量子同頻」主題，共同的主題會亮起來。'**
  String get guideS17L8;

  /// No description provided for @quantumNyTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子跨年'**
  String get quantumNyTitle;

  /// No description provided for @quantumNyDays.
  ///
  /// In zh, this message translates to:
  /// **'還有 {n} 天：12/31 量子中心午夜，到 101 原點和全世界一起倒數'**
  String quantumNyDays(int n);

  /// No description provided for @quantumNyTonight.
  ///
  /// In zh, this message translates to:
  /// **'今晚量子中心午夜，到 101 原點和全世界一起倒數'**
  String get quantumNyTonight;

  /// No description provided for @quantumNyZone.
  ///
  /// In zh, this message translates to:
  /// **'{places} 跨年了 🎆'**
  String quantumNyZone(String places);

  /// No description provided for @quantumNyTogether.
  ///
  /// In zh, this message translates to:
  /// **'此刻全世界共 {n} 人在量子世界一起跨年'**
  String quantumNyTogether(int n);

  /// No description provided for @quantumNyHappy.
  ///
  /// In zh, this message translates to:
  /// **'新年快樂'**
  String get quantumNyHappy;

  /// No description provided for @guideS17L9.
  ///
  /// In zh, this message translates to:
  /// **'量子跨年：12/31 各時區跨年時，那裡的氣泡一波波亮起金色光環，世界視角的光點也跟著變金色。量子中心午夜時，全蜂巢一起倒數最後 10 秒，101 原點放出全世界最大的光爆和 5 分鐘的煙火，並顯示這一刻一起跨年的人數。'**
  String get guideS17L9;

  /// No description provided for @quantumMeetAction.
  ///
  /// In zh, this message translates to:
  /// **'製作量子相遇卡'**
  String get quantumMeetAction;

  /// No description provided for @quantumMeetAsked.
  ///
  /// In zh, this message translates to:
  /// **'已邀請 {name} 一起製作量子相遇卡'**
  String quantumMeetAsked(String name);

  /// No description provided for @quantumMeetWait.
  ///
  /// In zh, this message translates to:
  /// **'剛剛邀請過了，稍等一下再試'**
  String get quantumMeetWait;

  /// No description provided for @quantumMeetAskTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子相遇卡'**
  String get quantumMeetAskTitle;

  /// No description provided for @quantumMeetAskBody.
  ///
  /// In zh, this message translates to:
  /// **'{name}（⬡ {code}）想和你把這次相遇做成一張分享卡。卡片上有雙方的暱稱、席位代號、當地時間和心情，不含任何位置。'**
  String quantumMeetAskBody(String name, String code);

  /// No description provided for @quantumMeetAccept.
  ///
  /// In zh, this message translates to:
  /// **'一起製作'**
  String get quantumMeetAccept;

  /// No description provided for @quantumMeetEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'量子相遇'**
  String get quantumMeetEyebrow;

  /// No description provided for @quantumMeetFooter.
  ///
  /// In zh, this message translates to:
  /// **'我們在量子世界相遇'**
  String get quantumMeetFooter;

  /// No description provided for @quantumMeetShare.
  ///
  /// In zh, this message translates to:
  /// **'分享相遇卡'**
  String get quantumMeetShare;

  /// No description provided for @quantumMeetShareText.
  ///
  /// In zh, this message translates to:
  /// **'{a} × {b}，我們在量子世界相遇了 ✨'**
  String quantumMeetShareText(String a, String b);

  /// No description provided for @guideS17L10.
  ///
  /// In zh, this message translates to:
  /// **'量子相遇卡：聊過天的人，長按氣泡可以邀請對方一起製作。雙方都同意後，各自拿到一張分享卡，上面有兩人的暱稱、席位代號、當地時間與晝夜色和心情，不含任何位置；第 4 圈的席位代號是金色的。'**
  String get guideS17L10;

  /// No description provided for @quantumOrbEntry.
  ///
  /// In zh, this message translates to:
  /// **'量子化身'**
  String get quantumOrbEntry;

  /// No description provided for @quantumOrbEntrySubtitle.
  ///
  /// In zh, this message translates to:
  /// **'你的頭像在量子世界裡會變成一顆水晶球'**
  String get quantumOrbEntrySubtitle;

  /// No description provided for @orbTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子化身'**
  String get orbTitle;

  /// No description provided for @orbSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'球緣和光暈永遠跟著你的心情'**
  String get orbSubtitle;

  /// No description provided for @orbStyleGlow.
  ///
  /// In zh, this message translates to:
  /// **'光球'**
  String get orbStyleGlow;

  /// No description provided for @orbStyleRing.
  ///
  /// In zh, this message translates to:
  /// **'星環'**
  String get orbStyleRing;

  /// No description provided for @orbStyleRainbow.
  ///
  /// In zh, this message translates to:
  /// **'彩虹'**
  String get orbStyleRainbow;

  /// No description provided for @orbFree.
  ///
  /// In zh, this message translates to:
  /// **'免費'**
  String get orbFree;

  /// No description provided for @orbOwned.
  ///
  /// In zh, this message translates to:
  /// **'已擁有'**
  String get orbOwned;

  /// No description provided for @orbInUse.
  ///
  /// In zh, this message translates to:
  /// **'使用中'**
  String get orbInUse;

  /// No description provided for @orbCosmeticNote.
  ///
  /// In zh, this message translates to:
  /// **'特殊款只是外觀，不影響任何功能或權益。買過的款式跟著帳號保存。'**
  String get orbCosmeticNote;

  /// No description provided for @orbRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢復購買'**
  String get orbRestore;

  /// No description provided for @orbPurchased.
  ///
  /// In zh, this message translates to:
  /// **'{name}已經是你的了 ✨'**
  String orbPurchased(String name);

  /// No description provided for @orbPurchaseFailed.
  ///
  /// In zh, this message translates to:
  /// **'購買沒有完成，請稍後再試'**
  String get orbPurchaseFailed;

  /// No description provided for @orbOwnedElsewhere.
  ///
  /// In zh, this message translates to:
  /// **'這筆購買已經用在另一個帳號上'**
  String get orbOwnedElsewhere;

  /// No description provided for @orbStoreUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'商店暫時連不上，請稍後再試'**
  String get orbStoreUnavailable;

  /// No description provided for @aiyaName.
  ///
  /// In zh, this message translates to:
  /// **'艾婭'**
  String get aiyaName;

  /// No description provided for @aiyaChip.
  ///
  /// In zh, this message translates to:
  /// **'艾婭 · AI'**
  String get aiyaChip;

  /// No description provided for @aiyaConsentTitle.
  ///
  /// In zh, this message translates to:
  /// **'和艾婭聊天之前'**
  String get aiyaConsentTitle;

  /// No description provided for @aiyaConsentBody.
  ///
  /// In zh, this message translates to:
  /// **'艾婭是 AI，由 Anthropic 的 Claude 提供。你傳給艾婭的文字會送到 Anthropic（美國）處理，不會附上你的身分、暱稱或位置；對話結束就刪除。艾婭的回覆可能出錯，不構成專業建議。'**
  String get aiyaConsentBody;

  /// No description provided for @aiyaConsentAgree.
  ///
  /// In zh, this message translates to:
  /// **'同意並開始'**
  String get aiyaConsentAgree;

  /// No description provided for @aiyaConsentLater.
  ///
  /// In zh, this message translates to:
  /// **'先不要'**
  String get aiyaConsentLater;

  /// No description provided for @aiyaGreeting.
  ///
  /// In zh, this message translates to:
  /// **'嗨，我是艾婭，住在量子中心的那道光。今晚想聊什麼？'**
  String get aiyaGreeting;

  /// No description provided for @aiyaFarewell.
  ///
  /// In zh, this message translates to:
  /// **'時間到了，我要回到光裡了。想我的時候再來敲門。'**
  String get aiyaFarewell;

  /// No description provided for @aiyaInputHint.
  ///
  /// In zh, this message translates to:
  /// **'跟艾婭說點什麼…'**
  String get aiyaInputHint;

  /// No description provided for @aiyaSend.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get aiyaSend;

  /// No description provided for @aiyaFreeLeft.
  ///
  /// In zh, this message translates to:
  /// **'今天免費還有 {n} 次'**
  String aiyaFreeLeft(int n);

  /// No description provided for @aiyaCreditsLeft.
  ///
  /// In zh, this message translates to:
  /// **'時光包 {n} 次'**
  String aiyaCreditsLeft(int n);

  /// No description provided for @aiyaTimeLeft.
  ///
  /// In zh, this message translates to:
  /// **'剩 {time}'**
  String aiyaTimeLeft(String time);

  /// No description provided for @aiyaEnd.
  ///
  /// In zh, this message translates to:
  /// **'結束聊天'**
  String get aiyaEnd;

  /// No description provided for @aiyaFiltered.
  ///
  /// In zh, this message translates to:
  /// **'這句話裡有不適合的字詞或聯絡方式，換個說法吧。'**
  String get aiyaFiltered;

  /// No description provided for @aiyaBusy.
  ///
  /// In zh, this message translates to:
  /// **'艾婭剛剛恍神了，再說一次好嗎？'**
  String get aiyaBusy;

  /// No description provided for @aiyaRefused.
  ///
  /// In zh, this message translates to:
  /// **'這個我不太能聊，換個話題好嗎？'**
  String get aiyaRefused;

  /// No description provided for @aiyaEnded.
  ///
  /// In zh, this message translates to:
  /// **'這次的聊天已經結束了。'**
  String get aiyaEnded;

  /// No description provided for @aiyaNoQuotaTitle.
  ///
  /// In zh, this message translates to:
  /// **'今天的免費次數用完了'**
  String get aiyaNoQuotaTitle;

  /// No description provided for @aiyaNoQuotaBody.
  ///
  /// In zh, this message translates to:
  /// **'每天有 3 次免費聊天，明天 00:00（台灣時間）重新計算。想現在繼續，可以買時光包，每次最多 10 分鐘。'**
  String get aiyaNoQuotaBody;

  /// No description provided for @aiyaResting.
  ///
  /// In zh, this message translates to:
  /// **'艾婭今晚累了，明天見。'**
  String get aiyaResting;

  /// No description provided for @aiyaDailyMax.
  ///
  /// In zh, this message translates to:
  /// **'今天已經聊很多了，明天再來找艾婭吧。'**
  String get aiyaDailyMax;

  /// No description provided for @aiyaPackTimes.
  ///
  /// In zh, this message translates to:
  /// **'{n} 次聊天'**
  String aiyaPackTimes(int n);

  /// No description provided for @aiyaPackNote.
  ///
  /// In zh, this message translates to:
  /// **'時光包綁定這支手機的帳號，刪除 App 或帳號後無法恢復。'**
  String get aiyaPackNote;

  /// No description provided for @aiyaPurchased.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {n} 次聊天 ✨'**
  String aiyaPurchased(int n);

  /// No description provided for @aiyaPurchaseFailed.
  ///
  /// In zh, this message translates to:
  /// **'購買沒有完成，請再試一次。'**
  String get aiyaPurchaseFailed;

  /// No description provided for @aiyaStoreUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'商店暫時連不上，請稍後再試'**
  String get aiyaStoreUnavailable;

  /// No description provided for @aiyaReport.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這句話'**
  String get aiyaReport;

  /// No description provided for @aiyaReported.
  ///
  /// In zh, this message translates to:
  /// **'已收到檢舉，我們會在 24 小時內處理。'**
  String get aiyaReported;

  /// No description provided for @aiyaSetting.
  ///
  /// In zh, this message translates to:
  /// **'艾婭（量子世界的 AI）'**
  String get aiyaSetting;

  /// No description provided for @aiyaSettingSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'關掉後，量子世界的光柱不再顯示艾婭'**
  String get aiyaSettingSubtitle;

  /// AIYA greets the user in the Quantum World light pillar, once a day
  ///
  /// In zh, this message translates to:
  /// **'嗨，歡迎來到量子世界。想聊天就點我。'**
  String get aiyaCameoHello;

  /// AIYA hosts the hourly chime in the light pillar
  ///
  /// In zh, this message translates to:
  /// **'{hour} 點了。我在光裡陪你。'**
  String aiyaCameoChime(int hour);

  /// Manual location fallback when GPS/Wi-Fi positioning fails (e.g. iPad without GPS)
  ///
  /// In zh, this message translates to:
  /// **'在地圖上選擇位置'**
  String get locationPickOnMap;

  /// Manual location fallback when GPS/Wi-Fi positioning fails (e.g. iPad without GPS)
  ///
  /// In zh, this message translates to:
  /// **'選擇你現在的位置'**
  String get locationPickTitle;

  /// Manual location fallback when GPS/Wi-Fi positioning fails (e.g. iPad without GPS)
  ///
  /// In zh, this message translates to:
  /// **'移動地圖，讓中間的光點對準你現在所在的地方'**
  String get locationPickHint;

  /// Manual location fallback when GPS/Wi-Fi positioning fails (e.g. iPad without GPS)
  ///
  /// In zh, this message translates to:
  /// **'就是這裡'**
  String get locationPickConfirm;

  /// No description provided for @aiyaPackEntry.
  ///
  /// In zh, this message translates to:
  /// **'＋ 時光包'**
  String get aiyaPackEntry;

  /// No description provided for @aiyaPacksTitle.
  ///
  /// In zh, this message translates to:
  /// **'時光包'**
  String get aiyaPacksTitle;

  /// No description provided for @aiyaPacksBody.
  ///
  /// In zh, this message translates to:
  /// **'每天有 3 次免費聊天；免費次數用完後，才會使用時光包的次數。每次聊天最多 10 分鐘。'**
  String get aiyaPacksBody;

  /// No description provided for @guideS1L6.
  ///
  /// In zh, this message translates to:
  /// **'抓不到位置時（例如在室內，或使用沒有 GPS 的 iPad），可以按「在地圖上選擇位置」：移動地圖，讓中間的光點對準你現在的位置，再按「就是這裡」。之後抓到真實位置，就會自動換過去。'**
  String get guideS1L6;

  /// No description provided for @guideS17L11.
  ///
  /// In zh, this message translates to:
  /// **'量子化身：點左上角的席位代號 →「量子化身」，你的頭像在量子世界裡會變成一顆水晶球。光球、星環兩款免費；彩虹水晶球為一次購買、永久擁有，換手機或重新安裝後可以按「恢復購買」找回。'**
  String get guideS17L11;

  /// No description provided for @guideS18Title.
  ///
  /// In zh, this message translates to:
  /// **'14. 艾婭 · AI'**
  String get guideS18Title;

  /// No description provided for @guideS18L1.
  ///
  /// In zh, this message translates to:
  /// **'艾婭是住在量子世界中央光柱裡的 AI，不是真人，她自己也會這樣說。進入量子世界後，點光柱底下的「艾婭 · AI」就能敲門聊天；第一次聊天前要先看完說明並同意。'**
  String get guideS18L1;

  /// No description provided for @guideS18L2.
  ///
  /// In zh, this message translates to:
  /// **'每次聊天最多 10 分鐘、20 則訊息。每天有 3 次免費，台灣時間 00:00 重新計算；每天最多 30 次。'**
  String get guideS18L2;

  /// No description provided for @guideS18L3.
  ///
  /// In zh, this message translates to:
  /// **'時光包：輸入框上方的「＋ 時光包」隨時可以購買 5 次或 20 次聊天，免費次數用完後才會使用。時光包綁定這支手機的帳號，刪除 App 或帳號後無法恢復；它是用完就沒有的消耗型商品，所以沒有「恢復購買」。'**
  String get guideS18L3;

  /// No description provided for @guideS18L4.
  ///
  /// In zh, this message translates to:
  /// **'艾婭不知道、也不會問你的位置與身分，只知道匿名的城市心情統計。她不談戀愛、不聊色情內容，也不提供醫療、法律或財務建議；長按她的回覆可以檢舉。聊天內容只暫存在這次對話，結束後不久就會自動刪除。'**
  String get guideS18L4;

  /// No description provided for @guideS18L5.
  ///
  /// In zh, this message translates to:
  /// **'艾婭偶爾會在光柱裡現身：整點報時、每天第一次進入量子世界，或不經意的偶遇；點她就能開始聊天。不想看到她，可以在設定裡關掉「艾婭（量子世界的 AI）」。'**
  String get guideS18L5;

  /// No description provided for @orbStyleXmas.
  ///
  /// In zh, this message translates to:
  /// **'聖誕'**
  String get orbStyleXmas;

  /// No description provided for @orbStyleNewYear.
  ///
  /// In zh, this message translates to:
  /// **'量子跨年'**
  String get orbStyleNewYear;

  /// No description provided for @orbLimited.
  ///
  /// In zh, this message translates to:
  /// **'限定款'**
  String get orbLimited;

  /// No description provided for @orbLimitedUntil.
  ///
  /// In zh, this message translates to:
  /// **'限定 · {date} 截止'**
  String orbLimitedUntil(String date);

  /// No description provided for @aiyaFriendTitle.
  ///
  /// In zh, this message translates to:
  /// **'艾婭之友'**
  String get aiyaFriendTitle;

  /// No description provided for @aiyaFriendSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'自動續訂的月費方案'**
  String get aiyaFriendSubtitle;

  /// No description provided for @aiyaFriendPerk1.
  ///
  /// In zh, this message translates to:
  /// **'每天 20 次聊天（免費是 3 次）'**
  String get aiyaFriendPerk1;

  /// No description provided for @aiyaFriendPerk2.
  ///
  /// In zh, this message translates to:
  /// **'每次聊 20 分鐘或 40 則'**
  String get aiyaFriendPerk2;

  /// No description provided for @aiyaFriendPerk3.
  ///
  /// In zh, this message translates to:
  /// **'艾婭休息時，也能找她聊'**
  String get aiyaFriendPerk3;

  /// No description provided for @aiyaFriendPerk4.
  ///
  /// In zh, this message translates to:
  /// **'艾婭換上專屬的「星光」造型（只有你看得到）'**
  String get aiyaFriendPerk4;

  /// No description provided for @aiyaFriendPrice.
  ///
  /// In zh, this message translates to:
  /// **'{price}／月'**
  String aiyaFriendPrice(String price);

  /// No description provided for @aiyaFriendSubscribe.
  ///
  /// In zh, this message translates to:
  /// **'訂閱'**
  String get aiyaFriendSubscribe;

  /// No description provided for @aiyaFriendTerms.
  ///
  /// In zh, this message translates to:
  /// **'訂閱期間為 1 個月，到期時會自動續訂並扣款，除非在到期前至少 24 小時關閉自動續訂。付款由 Apple 或 Google 帳戶處理，可以隨時到帳戶的訂閱設定管理或取消。時光包的次數會保留，每天 20 次用完後才會使用。'**
  String get aiyaFriendTerms;

  /// No description provided for @aiyaFriendActive.
  ///
  /// In zh, this message translates to:
  /// **'你是艾婭之友，有效到 {date}'**
  String aiyaFriendActive(String date);

  /// No description provided for @aiyaFriendManage.
  ///
  /// In zh, this message translates to:
  /// **'管理訂閱'**
  String get aiyaFriendManage;

  /// No description provided for @aiyaFriendRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢復購買'**
  String get aiyaFriendRestore;

  /// No description provided for @aiyaFriendWelcome.
  ///
  /// In zh, this message translates to:
  /// **'你成為艾婭之友了 ✨'**
  String get aiyaFriendWelcome;

  /// No description provided for @aiyaFriendRestored.
  ///
  /// In zh, this message translates to:
  /// **'已恢復艾婭之友'**
  String get aiyaFriendRestored;

  /// No description provided for @aiyaFriendNotFound.
  ///
  /// In zh, this message translates to:
  /// **'沒有找到有效的艾婭之友訂閱'**
  String get aiyaFriendNotFound;

  /// No description provided for @aiyaFriendElsewhere.
  ///
  /// In zh, this message translates to:
  /// **'這個訂閱已經用在另一個帳號'**
  String get aiyaFriendElsewhere;

  /// No description provided for @aiyaFriendEntry.
  ///
  /// In zh, this message translates to:
  /// **'艾婭之友 · 每天 20 次'**
  String get aiyaFriendEntry;

  /// No description provided for @aiyaFriendLeft.
  ///
  /// In zh, this message translates to:
  /// **'艾婭之友 · 今天還有 {n} 次'**
  String aiyaFriendLeft(int n);

  /// No description provided for @guideS17L12.
  ///
  /// In zh, this message translates to:
  /// **'限定款：聖誕水晶球（冬青花圈、會閃的金星、飄雪）賣到 12/25，量子跨年水晶球（金色時鐘刻度、輪流綻開的煙火，跨年那一刻綻開得特別大）賣到 1/1（台灣時間）。過了販售期就不再上架，買過的人永久保留，也可以恢復購買。'**
  String get guideS17L12;

  /// No description provided for @guideS14L6.
  ///
  /// In zh, this message translates to:
  /// **'國外城市以中央車站為中心，沒有中央車站的城市以市政府為中心。平行座標：開啟平行宇宙後，點地球左邊的按鈕，選一座城市，就會看到你在那座城市大約站在哪一帶；分享卡只寫城市，不寫地名。'**
  String get guideS14L6;

  /// No description provided for @guideS14L7.
  ///
  /// In zh, this message translates to:
  /// **'平行護照：跟平行城市的人聊天，雙方都說過話，就在那座城市蓋一個章；集滿 5 座城市得到「護照款」光球。從平行座標或設定打開。平行宇宙的人名字下面會顯示對方的當地時間與天色。'**
  String get guideS14L7;

  /// No description provided for @guideS17L13.
  ///
  /// In zh, this message translates to:
  /// **'量子集會：量子世界裡的集會改成量子集會。點左上角的席位代號 →「開量子集會」，填主題、選圖示和光色，你會坐進 101 旁第 3 圈的主持席，大家點集會光環就能加入。主持人可以發公告、觸發「量子應援」（所有參加者的光球同一刻一起亮），在地圖上點某人可以「移出集會」。每月免費一場（30 分鐘、50 人）；1 小時 200 人、2 小時 1000 人要買主辦券，一張開一場或延長一次（一場最長 12 小時），也可以先多買幾張。集會只在主持人按結束或時間到時結束，主持人離開量子世界或關掉 App 都照常進行；結束後大家拿到一張只寫人數與各大區分布的紀念卡。'**
  String get guideS17L13;

  /// No description provided for @guideS17L14.
  ///
  /// In zh, this message translates to:
  /// **'會長大的光球：星軌每完成一張量子相遇卡多一顆星（同一個人 24 小時內算一次，最多 24 顆）；年輪在量子世界累積待滿 3 小時多一圈（最多 12 圈）。成長紀錄跟著帳號，買之前就開始累積。'**
  String get guideS17L14;

  /// No description provided for @guideS17L15.
  ///
  /// In zh, this message translates to:
  /// **'送禮物：在地圖上點某人、或在聊天室右上角選「送禮物」，可以送光之花束（對方畫面綻開一束光，24 小時內光球旁有花瓣光點）、送一款光球，或糾纏款（兩人各一顆，配成一對，都在量子世界時有光繩相連）。對方可以收下或婉拒；婉拒或 7 天沒回應會退回給你，可以再送給別人。不想收禮物可以在設定裡關掉。'**
  String get guideS17L15;

  /// No description provided for @guideS17L16.
  ///
  /// In zh, this message translates to:
  /// **'更多限定款：情人節水晶球賣到 2/14，櫻花季水晶球賣到 4/10（台灣時間）。過了販售期就不再上架，買過的人永久保留。'**
  String get guideS17L16;

  /// No description provided for @guideS18L6.
  ///
  /// In zh, this message translates to:
  /// **'艾婭之友：在「＋ 時光包」裡選「艾婭之友」，是自動續訂的月費方案。每天 20 次聊天、每次 20 分鐘或 40 則，艾婭休息時也能聊，她還會換上只有你看得到的「星光」造型。每天 20 次用完後才扣時光包。訂閱會自動續訂，可以隨時在 Apple 或 Google 的訂閱設定取消；換手機後按「恢復購買」找回。'**
  String get guideS18L6;

  /// No description provided for @guideS18L7.
  ///
  /// In zh, this message translates to:
  /// **'語音通話：有通話時間時，打開艾婭會直接接通語音，像打電話一樣用說的聊天，也可以隨時插話；通話中輸入框右邊有靜音和 ✕ 結束。通話時間包有 30、60、180 分鐘，不會過期，依實際通話秒數扣除；艾婭之友每月另送 60 分鐘（當月有效，不累積）。沒有通話時間時，可以先用文字聊。第一次通話前要另外同意，語音由 OpenAI 處理；艾婭 3 分鐘沒聽到聲音會自動掛斷，每通最長 60 分鐘。'**
  String get guideS18L7;

  /// No description provided for @mapConsentTitle.
  ///
  /// In zh, this message translates to:
  /// **'要在地圖上顯示你的位置嗎？'**
  String get mapConsentTitle;

  /// No description provided for @mapConsentBody.
  ///
  /// In zh, this message translates to:
  /// **'允許後，每次你自己按下「打卡」或量子世界的「進入」，其他使用者會在地圖上看到你打卡的地方（不是即時位置）、暱稱與心情。不會自動打卡；離開 App 就從地圖上消失。你可以拒絕，也可以隨時在設定關掉。'**
  String get mapConsentBody;

  /// No description provided for @mapConsentAllow.
  ///
  /// In zh, this message translates to:
  /// **'在地圖上顯示我'**
  String get mapConsentAllow;

  /// No description provided for @mapConsentDecline.
  ///
  /// In zh, this message translates to:
  /// **'先不要'**
  String get mapConsentDecline;

  /// No description provided for @mapConsentDeclined.
  ///
  /// In zh, this message translates to:
  /// **'好的，你不會出現在任何人的地圖上。想打卡時再按一次就好。'**
  String get mapConsentDeclined;

  /// No description provided for @mapConsentSetting.
  ///
  /// In zh, this message translates to:
  /// **'在地圖上顯示我的位置'**
  String get mapConsentSetting;

  /// No description provided for @mapConsentSettingSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'關掉後立即結束打卡，你不會出現在任何人的地圖上'**
  String get mapConsentSettingSubtitle;

  /// No description provided for @wgErrInGroup.
  ///
  /// In zh, this message translates to:
  /// **'你已經在一個低語團裡了，先退出才能加入或開新的團。'**
  String get wgErrInGroup;

  /// No description provided for @wgErrFull.
  ///
  /// In zh, this message translates to:
  /// **'這個低語團已經 20 人了，請團主開通 7 天方案就能再加入。'**
  String get wgErrFull;

  /// No description provided for @wgErrPaidFull.
  ///
  /// In zh, this message translates to:
  /// **'這個低語團已經滿 100 人了。'**
  String get wgErrPaidFull;

  /// No description provided for @wgErrQr.
  ///
  /// In zh, this message translates to:
  /// **'這個 QR code 已經換新了，請團主給你新的。'**
  String get wgErrQr;

  /// No description provided for @wgErrEnded.
  ///
  /// In zh, this message translates to:
  /// **'這個低語團已經結束或不存在。'**
  String get wgErrEnded;

  /// No description provided for @wgErrFiltered.
  ///
  /// In zh, this message translates to:
  /// **'內容包含不適當的字詞，請修改後再送出。'**
  String get wgErrFiltered;

  /// No description provided for @wgErrHostLeave.
  ///
  /// In zh, this message translates to:
  /// **'團主不能直接退出，請先交棒給團員或解散低語團。'**
  String get wgErrHostLeave;

  /// No description provided for @wgErrBusy.
  ///
  /// In zh, this message translates to:
  /// **'暫時連不上，請稍後再試。'**
  String get wgErrBusy;

  /// No description provided for @wgErrName.
  ///
  /// In zh, this message translates to:
  /// **'請幫低語團取個名字。'**
  String get wgErrName;

  /// No description provided for @wgPassUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'商店暫時無法購買，請稍後再試。'**
  String get wgPassUnavailable;

  /// No description provided for @wgPassFailed.
  ///
  /// In zh, this message translates to:
  /// **'購買沒有完成，請再試一次。'**
  String get wgPassFailed;

  /// No description provided for @wgPassDone.
  ///
  /// In zh, this message translates to:
  /// **'已開通 7 天方案，這個低語團最多可以 100 人。'**
  String get wgPassDone;

  /// No description provided for @wgCreateTitle.
  ///
  /// In zh, this message translates to:
  /// **'開一個低語團'**
  String get wgCreateTitle;

  /// No description provided for @wgCreateBody.
  ///
  /// In zh, this message translates to:
  /// **'私人的團體：只有拿到你的 QR code 的人才能加入。可以集合、點名、放集合點。'**
  String get wgCreateBody;

  /// No description provided for @wgNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'團名'**
  String get wgNameLabel;

  /// No description provided for @wgColorLabel.
  ///
  /// In zh, this message translates to:
  /// **'團色'**
  String get wgColorLabel;

  /// No description provided for @wgDaysLabel.
  ///
  /// In zh, this message translates to:
  /// **'行程 {n} 天（含今天）'**
  String wgDaysLabel(int n);

  /// No description provided for @wgFreeNote.
  ///
  /// In zh, this message translates to:
  /// **'20 人以內免費；超過 20 人時，團主開通 7 天方案就能到 100 人。'**
  String get wgFreeNote;

  /// No description provided for @wgTourChipTitle.
  ///
  /// In zh, this message translates to:
  /// **'要帶旅行團？'**
  String get wgTourChipTitle;

  /// No description provided for @wgTourChipBody.
  ///
  /// In zh, this message translates to:
  /// **'「旅行團 TourChip」是我們專為領隊、導遊做的 App：副領隊、分組、公告、行程表都有。'**
  String get wgTourChipBody;

  /// No description provided for @wgTourChipButton.
  ///
  /// In zh, this message translates to:
  /// **'去 App Store 看看'**
  String get wgTourChipButton;

  /// No description provided for @wgCreateButton.
  ///
  /// In zh, this message translates to:
  /// **'開團'**
  String get wgCreateButton;

  /// No description provided for @wgJoined.
  ///
  /// In zh, this message translates to:
  /// **'已加入「{name}」，你是 {no} 號'**
  String wgJoined(String name, int no);

  /// No description provided for @wgJoinTitle.
  ///
  /// In zh, this message translates to:
  /// **'加入低語團'**
  String get wgJoinTitle;

  /// No description provided for @wgJoinBody.
  ///
  /// In zh, this message translates to:
  /// **'用手機相機掃團主的 QR code 最快；也可以輸入 8 碼團代碼。'**
  String get wgJoinBody;

  /// No description provided for @wgJoinButton.
  ///
  /// In zh, this message translates to:
  /// **'加入'**
  String get wgJoinButton;

  /// No description provided for @wgButtonLabel.
  ///
  /// In zh, this message translates to:
  /// **'低語團 {name}'**
  String wgButtonLabel(String name);

  /// No description provided for @wgCount.
  ///
  /// In zh, this message translates to:
  /// **'{n}／{limit} 人'**
  String wgCount(int n, int limit);

  /// No description provided for @wgUntil.
  ///
  /// In zh, this message translates to:
  /// **'到 {date}'**
  String wgUntil(String date);

  /// No description provided for @wgMyNo.
  ///
  /// In zh, this message translates to:
  /// **'我是 {n} 號'**
  String wgMyNo(int n);

  /// No description provided for @wgCallButton.
  ///
  /// In zh, this message translates to:
  /// **'集合'**
  String get wgCallButton;

  /// No description provided for @wgCallDone.
  ///
  /// In zh, this message translates to:
  /// **'人齊了，結束集合'**
  String get wgCallDone;

  /// No description provided for @wgRollButton.
  ///
  /// In zh, this message translates to:
  /// **'點名'**
  String get wgRollButton;

  /// No description provided for @wgRollSummary.
  ///
  /// In zh, this message translates to:
  /// **'點名：到了 {here}／{total}'**
  String wgRollSummary(int here, int total);

  /// No description provided for @wgMembersTitle.
  ///
  /// In zh, this message translates to:
  /// **'團員 {n} 人（點一下可以備註、交棒或移除）'**
  String wgMembersTitle(int n);

  /// No description provided for @wgNoMembers.
  ///
  /// In zh, this message translates to:
  /// **'還沒有團員，按「QR code」讓大家掃描加入。'**
  String get wgNoMembers;

  /// No description provided for @wgQrButton.
  ///
  /// In zh, this message translates to:
  /// **'QR code'**
  String get wgQrButton;

  /// No description provided for @wgDissolveAsk.
  ///
  /// In zh, this message translates to:
  /// **'要解散這個低語團嗎？所有團員會收到通知，名單與紀錄會全部刪除。'**
  String get wgDissolveAsk;

  /// No description provided for @wgDissolve.
  ///
  /// In zh, this message translates to:
  /// **'解散'**
  String get wgDissolve;

  /// No description provided for @wgCallIn.
  ///
  /// In zh, this message translates to:
  /// **'{n} 分鐘後集合'**
  String wgCallIn(int n);

  /// No description provided for @wgCallNow.
  ///
  /// In zh, this message translates to:
  /// **'現在集合'**
  String get wgCallNow;

  /// No description provided for @wgAckSummary.
  ///
  /// In zh, this message translates to:
  /// **'收到 {acked}／{total}'**
  String wgAckSummary(int acked, int total);

  /// No description provided for @wgAnswerHere.
  ///
  /// In zh, this message translates to:
  /// **'我到了'**
  String get wgAnswerHere;

  /// No description provided for @wgAnswer5min.
  ///
  /// In zh, this message translates to:
  /// **'還要 5 分鐘'**
  String get wgAnswer5min;

  /// No description provided for @wgAnswerHelp.
  ///
  /// In zh, this message translates to:
  /// **'需要幫忙'**
  String get wgAnswerHelp;

  /// No description provided for @wgNoReply.
  ///
  /// In zh, this message translates to:
  /// **'沒回'**
  String get wgNoReply;

  /// No description provided for @wgStateAck.
  ///
  /// In zh, this message translates to:
  /// **'收到'**
  String get wgStateAck;

  /// No description provided for @wgStateSeen.
  ///
  /// In zh, this message translates to:
  /// **'看了沒回'**
  String get wgStateSeen;

  /// No description provided for @wgStateNone.
  ///
  /// In zh, this message translates to:
  /// **'沒反應'**
  String get wgStateNone;

  /// No description provided for @wgPassTitle.
  ///
  /// In zh, this message translates to:
  /// **'低語團 7 天方案'**
  String get wgPassTitle;

  /// No description provided for @wgPassBody.
  ///
  /// In zh, this message translates to:
  /// **'20 人以內免費。開通後這個團最多 100 人，直到低語團結束；一次購買只用在這一團，不會自動續費。'**
  String get wgPassBody;

  /// No description provided for @wgPassButton.
  ///
  /// In zh, this message translates to:
  /// **'開通 7 天方案'**
  String get wgPassButton;

  /// No description provided for @wgHostIs.
  ///
  /// In zh, this message translates to:
  /// **'團主：{name}'**
  String wgHostIs(String name);

  /// No description provided for @wgNoCall.
  ///
  /// In zh, this message translates to:
  /// **'目前沒有集合呼叫。團主一按「集合」，你的手機就會響。'**
  String get wgNoCall;

  /// No description provided for @wgRollAsk.
  ///
  /// In zh, this message translates to:
  /// **'團主在點名'**
  String get wgRollAsk;

  /// No description provided for @wgLeaveAsk.
  ///
  /// In zh, this message translates to:
  /// **'要退出這個低語團嗎？'**
  String get wgLeaveAsk;

  /// No description provided for @wgLeave.
  ///
  /// In zh, this message translates to:
  /// **'退出低語團'**
  String get wgLeave;

  /// No description provided for @wgCallTitle.
  ///
  /// In zh, this message translates to:
  /// **'集合！'**
  String get wgCallTitle;

  /// No description provided for @wgAcked.
  ///
  /// In zh, this message translates to:
  /// **'✓ 已經告訴團主你收到了'**
  String get wgAcked;

  /// No description provided for @wgAckButton.
  ///
  /// In zh, this message translates to:
  /// **'收到'**
  String get wgAckButton;

  /// No description provided for @wgCallSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'集合呼叫'**
  String get wgCallSheetTitle;

  /// No description provided for @wgNow.
  ///
  /// In zh, this message translates to:
  /// **'現在'**
  String get wgNow;

  /// No description provided for @wgInMinutes.
  ///
  /// In zh, this message translates to:
  /// **'{n} 分鐘後'**
  String wgInMinutes(int n);

  /// No description provided for @wgPlaceLabel.
  ///
  /// In zh, this message translates to:
  /// **'集合點說明'**
  String get wgPlaceLabel;

  /// No description provided for @wgPlaceHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：捷運西門站 6 號出口'**
  String get wgPlaceHint;

  /// No description provided for @wgPlaceNote.
  ///
  /// In zh, this message translates to:
  /// **'集合點會放在你現在的位置，團員看得到距離與方向。'**
  String get wgPlaceNote;

  /// No description provided for @wgSendCall.
  ///
  /// In zh, this message translates to:
  /// **'送出集合呼叫'**
  String get wgSendCall;

  /// No description provided for @wgNoLocation.
  ///
  /// In zh, this message translates to:
  /// **'抓不到你的位置，沒辦法放集合點。'**
  String get wgNoLocation;

  /// No description provided for @wgQrTitle.
  ///
  /// In zh, this message translates to:
  /// **'讓大家掃描加入'**
  String get wgQrTitle;

  /// No description provided for @wgQrBody.
  ///
  /// In zh, this message translates to:
  /// **'用手機相機掃描就能加入；也可以輸入下面的團代碼。'**
  String get wgQrBody;

  /// No description provided for @wgShareText.
  ///
  /// In zh, this message translates to:
  /// **'加入我的低語團「{name}」：{url}'**
  String wgShareText(String name, String url);

  /// No description provided for @wgShare.
  ///
  /// In zh, this message translates to:
  /// **'分享連結'**
  String get wgShare;

  /// No description provided for @wgRotateAsk.
  ///
  /// In zh, this message translates to:
  /// **'要換新 QR code 嗎？舊的 QR code 和連結會立即失效。'**
  String get wgRotateAsk;

  /// No description provided for @wgRotate.
  ///
  /// In zh, this message translates to:
  /// **'換新 QR code'**
  String get wgRotate;

  /// No description provided for @wgMemberTitle.
  ///
  /// In zh, this message translates to:
  /// **'{no} 號'**
  String wgMemberTitle(int no);

  /// No description provided for @wgEditNote.
  ///
  /// In zh, this message translates to:
  /// **'備註'**
  String get wgEditNote;

  /// No description provided for @wgHandoff.
  ///
  /// In zh, this message translates to:
  /// **'交棒給他當團主'**
  String get wgHandoff;

  /// No description provided for @wgHandoffAsk.
  ///
  /// In zh, this message translates to:
  /// **'要把團主交給 {no} 號嗎？你會變成團員。'**
  String wgHandoffAsk(int no);

  /// No description provided for @wgKick.
  ///
  /// In zh, this message translates to:
  /// **'移出低語團'**
  String get wgKick;

  /// No description provided for @wgKickAsk.
  ///
  /// In zh, this message translates to:
  /// **'要把 {no} 號移出低語團嗎？'**
  String wgKickAsk(int no);

  /// No description provided for @wgNotePrivate.
  ///
  /// In zh, this message translates to:
  /// **'備註只有你看得到，例如名字或房號。'**
  String get wgNotePrivate;

  /// No description provided for @wgSave.
  ///
  /// In zh, this message translates to:
  /// **'儲存'**
  String get wgSave;

  /// No description provided for @wgConfirm.
  ///
  /// In zh, this message translates to:
  /// **'確定'**
  String get wgConfirm;

  /// No description provided for @wgCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get wgCancel;

  /// No description provided for @wgSettingCreate.
  ///
  /// In zh, this message translates to:
  /// **'開一個低語團'**
  String get wgSettingCreate;

  /// No description provided for @wgSettingCreateSub.
  ///
  /// In zh, this message translates to:
  /// **'私人團體：旅行、校外教學、登山、出遊時集合與點名'**
  String get wgSettingCreateSub;

  /// No description provided for @wgSettingJoin.
  ///
  /// In zh, this message translates to:
  /// **'加入低語團'**
  String get wgSettingJoin;

  /// No description provided for @wgSettingJoinSub.
  ///
  /// In zh, this message translates to:
  /// **'輸入團主給你的 8 碼團代碼'**
  String get wgSettingJoinSub;

  /// No description provided for @wgSettingOpen.
  ///
  /// In zh, this message translates to:
  /// **'我的低語團：{name}'**
  String wgSettingOpen(String name);

  /// No description provided for @wgChannelName.
  ///
  /// In zh, this message translates to:
  /// **'低語團集合'**
  String get wgChannelName;

  /// No description provided for @wgChannelDesc.
  ///
  /// In zh, this message translates to:
  /// **'團主按下「集合」時的提醒'**
  String get wgChannelDesc;

  /// No description provided for @guideS19Title.
  ///
  /// In zh, this message translates to:
  /// **'15. 低語團'**
  String get guideS19Title;

  /// No description provided for @guideS19L1.
  ///
  /// In zh, this message translates to:
  /// **'低語團是私人的團體，適合旅行、校外教學、登山、出遊或活動工作人員。設定 → 集會 →「開一個低語團」，取團名、選團色和天數（最長 7 天）就開好了。'**
  String get guideS19L1;

  /// No description provided for @guideS19L2.
  ///
  /// In zh, this message translates to:
  /// **'入團：團主按地圖下方的低語團按鈕 →「QR code」，團員用手機相機掃描就會打開 App 加入；也可以在設定 → 集會 →「加入低語團」輸入 8 碼團代碼。外人無法搜尋或申請，團主可以隨時換新 QR code。'**
  String get guideS19L2;

  /// No description provided for @guideS19L3.
  ///
  /// In zh, this message translates to:
  /// **'集合：團主按「集合」，選時間、寫集合點說明，團員的手機會響專屬音效並震動「短短長」，打開 App 會看到倒數、集合點的距離與方向，以及地圖上的團色光柱。沒按「收到」的人每分鐘再提醒一次，最多 3 次；團主看得到誰收到、誰看了沒回、誰沒反應。'**
  String get guideS19L3;

  /// No description provided for @guideS19L4.
  ///
  /// In zh, this message translates to:
  /// **'點名：團主按「點名」，團員一樣會收到音效與震動，按「我到了」「還要 5 分鐘」或「需要幫忙」。團主看不到團員的位置，只看得到大家的回覆。'**
  String get guideS19L4;

  /// No description provided for @guideS19L5.
  ///
  /// In zh, this message translates to:
  /// **'20 人以內免費；超過 20 人時，團主可以購買「低語團 7 天方案」，這個團最多 100 人，直到結束。團員永遠免費。低語團最長 7 天，到期或團主解散後，名單與紀錄全部刪除。'**
  String get guideS19L5;

  /// No description provided for @wgFlagButton.
  ///
  /// In zh, this message translates to:
  /// **'舉旗'**
  String get wgFlagButton;

  /// No description provided for @wgFlagHost.
  ///
  /// In zh, this message translates to:
  /// **'團主'**
  String get wgFlagHost;

  /// No description provided for @wgFlagHint.
  ///
  /// In zh, this message translates to:
  /// **'舉起手機，讓大家在人群裡找到你。點一下關閉。'**
  String get wgFlagHint;

  /// No description provided for @wgLostButton.
  ///
  /// In zh, this message translates to:
  /// **'我迷路了'**
  String get wgLostButton;

  /// No description provided for @wgFound.
  ///
  /// In zh, this message translates to:
  /// **'我找到團了'**
  String get wgFound;

  /// No description provided for @wgLostSent.
  ///
  /// In zh, this message translates to:
  /// **'已把位置傳給團主，原地等一下或往集合點走。'**
  String get wgLostSent;

  /// No description provided for @wgLostTitleAsk.
  ///
  /// In zh, this message translates to:
  /// **'傳位置給團主？'**
  String get wgLostTitleAsk;

  /// No description provided for @wgLostAsk.
  ///
  /// In zh, this message translates to:
  /// **'會把你此刻的位置傳一次給團主，團主的手機會響起提醒，地圖上也會出現你的位置。只傳這一次，不會持續追蹤；30 分鐘後自動刪除，找到團也可以按「我找到團了」取消。'**
  String get wgLostAsk;

  /// No description provided for @wgLostSend.
  ///
  /// In zh, this message translates to:
  /// **'傳送我的位置'**
  String get wgLostSend;

  /// No description provided for @wgLostTitle.
  ///
  /// In zh, this message translates to:
  /// **'迷路的團員 {n} 人'**
  String wgLostTitle(int n);

  /// No description provided for @wgMinutesAgo.
  ///
  /// In zh, this message translates to:
  /// **'{n} 分鐘前'**
  String wgMinutesAgo(int n);

  /// No description provided for @wgNavigate.
  ///
  /// In zh, this message translates to:
  /// **'導航過去'**
  String get wgNavigate;

  /// No description provided for @wgFoundThem.
  ///
  /// In zh, this message translates to:
  /// **'找到了'**
  String get wgFoundThem;

  /// No description provided for @guideS19L6.
  ///
  /// In zh, this message translates to:
  /// **'找人：在人群裡找不到彼此時，按「舉旗」，整個螢幕會變成團色並閃爍、顯示你的團號，舉起來讓大家看到。真的走散了，團員可以按「我迷路了」，把此刻的位置傳一次給團主（只傳這一次，30 分鐘後刪除），團主的手機會響起提醒，地圖上出現紅色圖釘，可以直接導航過去。'**
  String get guideS19L6;

  /// No description provided for @wgLostAlert.
  ///
  /// In zh, this message translates to:
  /// **'{no} 號迷路了'**
  String wgLostAlert(int no);

  /// No description provided for @wgHelpAlert.
  ///
  /// In zh, this message translates to:
  /// **'{no} 號需要幫忙'**
  String wgHelpAlert(String no);

  /// No description provided for @wgViewList.
  ///
  /// In zh, this message translates to:
  /// **'查看低語團'**
  String get wgViewList;

  /// No description provided for @aiyaCameoChimeNight.
  ///
  /// In zh, this message translates to:
  /// **'{hour} 點了。還醒著的人，我在光裡陪你。'**
  String aiyaCameoChimeNight(int hour);

  /// No description provided for @aiyaCameoChimeMorning.
  ///
  /// In zh, this message translates to:
  /// **'{hour} 點了，早安。今天也慢慢來。'**
  String aiyaCameoChimeMorning(int hour);

  /// No description provided for @aiyaCameoChimeEvening.
  ///
  /// In zh, this message translates to:
  /// **'{hour} 點了。今晚的城市，你好嗎？'**
  String aiyaCameoChimeEvening(int hour);

  /// No description provided for @aiyaCameoNyReady.
  ///
  /// In zh, this message translates to:
  /// **'準備好了嗎？我們一起倒數！'**
  String get aiyaCameoNyReady;

  /// No description provided for @aiyaCameoNewYear.
  ///
  /// In zh, this message translates to:
  /// **'新年快樂！{year}，我們在同一個房間。'**
  String aiyaCameoNewYear(int year);

  /// No description provided for @aiyaSkinEntry.
  ///
  /// In zh, this message translates to:
  /// **'✦ 造型'**
  String get aiyaSkinEntry;

  /// No description provided for @aiyaSkinTitle.
  ///
  /// In zh, this message translates to:
  /// **'艾婭的造型'**
  String get aiyaSkinTitle;

  /// No description provided for @aiyaSkinSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'只有你看得到自己的艾婭換造型'**
  String get aiyaSkinSubtitle;

  /// No description provided for @aiyaSkinNone.
  ///
  /// In zh, this message translates to:
  /// **'原本的艾婭'**
  String get aiyaSkinNone;

  /// No description provided for @aiyaSkinStarlight.
  ///
  /// In zh, this message translates to:
  /// **'星光'**
  String get aiyaSkinStarlight;

  /// No description provided for @aiyaSkinStarlightSub.
  ///
  /// In zh, this message translates to:
  /// **'艾婭之友專屬'**
  String get aiyaSkinStarlightSub;

  /// No description provided for @aiyaSkinXmas.
  ///
  /// In zh, this message translates to:
  /// **'聖誕'**
  String get aiyaSkinXmas;

  /// No description provided for @aiyaSkinNewYear.
  ///
  /// In zh, this message translates to:
  /// **'量子跨年'**
  String get aiyaSkinNewYear;

  /// No description provided for @aiyaSkinNote.
  ///
  /// In zh, this message translates to:
  /// **'節日造型是一次購買、永久擁有，只改變艾婭的樣子，不影響聊天次數。限定款過了販售期就不再上架。'**
  String get aiyaSkinNote;

  /// No description provided for @orbStyleStarTrail.
  ///
  /// In zh, this message translates to:
  /// **'星軌'**
  String get orbStyleStarTrail;

  /// No description provided for @orbStyleRings.
  ///
  /// In zh, this message translates to:
  /// **'年輪'**
  String get orbStyleRings;

  /// No description provided for @orbGrowNote.
  ///
  /// In zh, this message translates to:
  /// **'會長大的光球：星軌每完成一張量子相遇卡多一顆星（同一個人 24 小時內算一次，最多 24 顆）；年輪在量子世界累積待滿 3 小時多一圈（最多 12 圈）。成長紀錄跟著帳號，現在就開始累積，只記數量，不記對象和地點。'**
  String get orbGrowNote;

  /// No description provided for @orbGrowStars.
  ///
  /// In zh, this message translates to:
  /// **'已累積 {count} 顆星'**
  String orbGrowStars(int count);

  /// No description provided for @orbGrowRings.
  ///
  /// In zh, this message translates to:
  /// **'已累積 {count} 圈'**
  String orbGrowRings(int count);

  /// No description provided for @giftAction.
  ///
  /// In zh, this message translates to:
  /// **'送禮物'**
  String get giftAction;

  /// No description provided for @giftSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'送禮物給 {name}'**
  String giftSheetTitle(String name);

  /// No description provided for @giftPickStyle.
  ///
  /// In zh, this message translates to:
  /// **'挑一款光球送給 {name}'**
  String giftPickStyle(String name);

  /// No description provided for @giftBouquetName.
  ///
  /// In zh, this message translates to:
  /// **'光之花束'**
  String get giftBouquetName;

  /// No description provided for @giftBouquetDesc.
  ///
  /// In zh, this message translates to:
  /// **'對方收下時畫面綻開一束光，之後 24 小時光球旁有一圈花瓣光點'**
  String get giftBouquetDesc;

  /// No description provided for @giftOrbName.
  ///
  /// In zh, this message translates to:
  /// **'送一款光球'**
  String get giftOrbName;

  /// No description provided for @giftOrbDesc.
  ///
  /// In zh, this message translates to:
  /// **'你挑一款，對方收下後永久擁有'**
  String get giftOrbDesc;

  /// No description provided for @giftPairName.
  ///
  /// In zh, this message translates to:
  /// **'糾纏款'**
  String get giftPairName;

  /// No description provided for @giftPairDesc.
  ///
  /// In zh, this message translates to:
  /// **'你和對方各一顆，配成一對；兩人都在量子世界時有光繩相連'**
  String get giftPairDesc;

  /// No description provided for @giftPairYouHave.
  ///
  /// In zh, this message translates to:
  /// **'你已經有糾纏款配對了'**
  String get giftPairYouHave;

  /// No description provided for @giftNote.
  ///
  /// In zh, this message translates to:
  /// **'對方可以收下或婉拒；婉拒或 7 天沒回應會退回給你，可以再送給別人。'**
  String get giftNote;

  /// No description provided for @giftVouchersTitle.
  ///
  /// In zh, this message translates to:
  /// **'退回的禮物（不用再付錢）'**
  String get giftVouchersTitle;

  /// No description provided for @giftSendVoucher.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get giftSendVoucher;

  /// No description provided for @giftSent.
  ///
  /// In zh, this message translates to:
  /// **'禮物已送給 {name}，等對方收下'**
  String giftSent(String name);

  /// No description provided for @giftReturnedOff.
  ///
  /// In zh, this message translates to:
  /// **'對方關掉了接收禮物，禮物已退回給你'**
  String get giftReturnedOff;

  /// No description provided for @giftReturnedBlocked.
  ///
  /// In zh, this message translates to:
  /// **'無法送給這個人，禮物已退回給你'**
  String get giftReturnedBlocked;

  /// No description provided for @giftReturnedOwned.
  ///
  /// In zh, this message translates to:
  /// **'對方已經有這款光球，禮物已退回給你，可以改送別款'**
  String get giftReturnedOwned;

  /// No description provided for @giftReturnedPaired.
  ///
  /// In zh, this message translates to:
  /// **'對方已經有糾纏款配對，禮物已退回給你'**
  String get giftReturnedPaired;

  /// No description provided for @giftReturnedYouPaired.
  ///
  /// In zh, this message translates to:
  /// **'你已經有糾纏款配對，禮物已退回給你'**
  String get giftReturnedYouPaired;

  /// No description provided for @giftReturnedGeneric.
  ///
  /// In zh, this message translates to:
  /// **'禮物已退回給你，可以再送給別人'**
  String get giftReturnedGeneric;

  /// No description provided for @giftStoreUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'商店暫時無法使用'**
  String get giftStoreUnavailable;

  /// No description provided for @giftFailed.
  ///
  /// In zh, this message translates to:
  /// **'送禮沒有完成，請稍後再試'**
  String get giftFailed;

  /// No description provided for @giftFromBouquet.
  ///
  /// In zh, this message translates to:
  /// **'{name} 送你一束光之花束'**
  String giftFromBouquet(String name);

  /// No description provided for @giftFromOrb.
  ///
  /// In zh, this message translates to:
  /// **'{name} 送你一款光球「{style}」'**
  String giftFromOrb(String name, String style);

  /// No description provided for @giftFromPair.
  ///
  /// In zh, this message translates to:
  /// **'{name} 想和你配成糾纏款'**
  String giftFromPair(String name);

  /// No description provided for @giftInboxTitle.
  ///
  /// In zh, this message translates to:
  /// **'收到的禮物'**
  String get giftInboxTitle;

  /// No description provided for @giftInboxEmpty.
  ///
  /// In zh, this message translates to:
  /// **'目前沒有禮物'**
  String get giftInboxEmpty;

  /// No description provided for @giftInboxNote.
  ///
  /// In zh, this message translates to:
  /// **'婉拒的禮物會退回給對方；7 天沒回覆也會自動退回。'**
  String get giftInboxNote;

  /// No description provided for @giftAccept.
  ///
  /// In zh, this message translates to:
  /// **'收下'**
  String get giftAccept;

  /// No description provided for @giftDecline.
  ///
  /// In zh, this message translates to:
  /// **'婉拒'**
  String get giftDecline;

  /// No description provided for @giftDeclined.
  ///
  /// In zh, this message translates to:
  /// **'已婉拒，禮物會退回給對方'**
  String get giftDeclined;

  /// No description provided for @giftAcceptedOrb.
  ///
  /// In zh, this message translates to:
  /// **'收下了！到量子化身就能換上'**
  String get giftAcceptedOrb;

  /// No description provided for @giftAcceptedPair.
  ///
  /// In zh, this message translates to:
  /// **'你和 {name} 配成糾纏款了'**
  String giftAcceptedPair(String name);

  /// No description provided for @giftAcceptedBouquet.
  ///
  /// In zh, this message translates to:
  /// **'收下了光之花束，24 小時內你的光球旁會有花瓣光點'**
  String get giftAcceptedBouquet;

  /// No description provided for @giftAlreadyOwned.
  ///
  /// In zh, this message translates to:
  /// **'你已經有這款光球了，禮物退回給對方'**
  String get giftAlreadyOwned;

  /// No description provided for @giftAlreadyPaired.
  ///
  /// In zh, this message translates to:
  /// **'已經有糾纏款配對了，禮物退回給對方'**
  String get giftAlreadyPaired;

  /// No description provided for @giftSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'禮物'**
  String get giftSettingsTitle;

  /// No description provided for @giftReceiveToggle.
  ///
  /// In zh, this message translates to:
  /// **'接收禮物'**
  String get giftReceiveToggle;

  /// No description provided for @giftReceiveToggleSub.
  ///
  /// In zh, this message translates to:
  /// **'關掉後，別人送的禮物會直接退回給對方'**
  String get giftReceiveToggleSub;

  /// No description provided for @giftVouchersHint.
  ///
  /// In zh, this message translates to:
  /// **'在對方的選單裡點「送禮物」就能再送出'**
  String get giftVouchersHint;

  /// No description provided for @giftUnpair.
  ///
  /// In zh, this message translates to:
  /// **'解除糾纏款配對'**
  String get giftUnpair;

  /// No description provided for @giftUnpairConfirm.
  ///
  /// In zh, this message translates to:
  /// **'確定要解除和 {name} 的糾纏款配對嗎？兩人都會保留糾纏款光球，但不再有光繩相連。'**
  String giftUnpairConfirm(String name);

  /// No description provided for @orbStylePair.
  ///
  /// In zh, this message translates to:
  /// **'糾纏款'**
  String get orbStylePair;

  /// No description provided for @giftPairedWith.
  ///
  /// In zh, this message translates to:
  /// **'糾纏款配對：{name}'**
  String giftPairedWith(String name);

  /// No description provided for @giftInboxCount.
  ///
  /// In zh, this message translates to:
  /// **'收到的禮物（{count}）'**
  String giftInboxCount(int count);

  /// No description provided for @giftVouchersCount.
  ///
  /// In zh, this message translates to:
  /// **'退回的禮物 {count} 份'**
  String giftVouchersCount(int count);

  /// No description provided for @giftBlockedOff.
  ///
  /// In zh, this message translates to:
  /// **'對方關掉了接收禮物，這次不會扣款'**
  String get giftBlockedOff;

  /// No description provided for @giftBlockedBlocked.
  ///
  /// In zh, this message translates to:
  /// **'無法送禮物給這個人，這次不會扣款'**
  String get giftBlockedBlocked;

  /// No description provided for @giftBlockedOwned.
  ///
  /// In zh, this message translates to:
  /// **'對方已經有這款光球了，換一款送吧（這次不會扣款）'**
  String get giftBlockedOwned;

  /// No description provided for @giftBlockedPaired.
  ///
  /// In zh, this message translates to:
  /// **'對方已經有糾纏款配對了，這次不會扣款'**
  String get giftBlockedPaired;

  /// No description provided for @orbStyleValentine.
  ///
  /// In zh, this message translates to:
  /// **'情人節'**
  String get orbStyleValentine;

  /// No description provided for @orbStyleSakura.
  ///
  /// In zh, this message translates to:
  /// **'櫻花季'**
  String get orbStyleSakura;

  /// No description provided for @parallelCoords.
  ///
  /// In zh, this message translates to:
  /// **'平行座標'**
  String get parallelCoords;

  /// No description provided for @parallelCoordsHome.
  ///
  /// In zh, this message translates to:
  /// **'離{city}的中心 {km} 公里'**
  String parallelCoordsHome(String city, String km);

  /// No description provided for @parallelCoordsIn.
  ///
  /// In zh, this message translates to:
  /// **'在{city}，你大約站在'**
  String parallelCoordsIn(String city);

  /// No description provided for @parallelCoordsSea.
  ///
  /// In zh, this message translates to:
  /// **'海上或沒有地名的地方'**
  String get parallelCoordsSea;

  /// No description provided for @parallelCoordsOutside.
  ///
  /// In zh, this message translates to:
  /// **'這座城市的範圍之外'**
  String get parallelCoordsOutside;

  /// No description provided for @parallelCoordsNote.
  ///
  /// In zh, this message translates to:
  /// **'{city}的人開啟平行宇宙時，會在這一帶看到你（模糊到約 500 公尺）。'**
  String parallelCoordsNote(String city);

  /// No description provided for @parallelCoordsFailed.
  ///
  /// In zh, this message translates to:
  /// **'暫時查不到地名，稍後再試'**
  String get parallelCoordsFailed;

  /// No description provided for @parallelCardTitle.
  ///
  /// In zh, this message translates to:
  /// **'此刻，我在平行宇宙的{city}'**
  String parallelCardTitle(String city);

  /// No description provided for @parallelCardShareText.
  ///
  /// In zh, this message translates to:
  /// **'此刻，我在平行宇宙的{city}。打開城市低語，你也能走進另一座城市。'**
  String parallelCardShareText(String city);

  /// No description provided for @parallelCoordsShare.
  ///
  /// In zh, this message translates to:
  /// **'分享卡片'**
  String get parallelCoordsShare;

  /// No description provided for @orbStylePassport.
  ///
  /// In zh, this message translates to:
  /// **'護照款'**
  String get orbStylePassport;

  /// No description provided for @passportTitle.
  ///
  /// In zh, this message translates to:
  /// **'平行護照'**
  String get passportTitle;

  /// No description provided for @passportCount.
  ///
  /// In zh, this message translates to:
  /// **'已收集 {count} 座城市'**
  String passportCount(int count);

  /// No description provided for @passportRewardProgress.
  ///
  /// In zh, this message translates to:
  /// **'再收集 {count} 座城市，就能得到「護照款」光球'**
  String passportRewardProgress(int count);

  /// No description provided for @passportRewardDone.
  ///
  /// In zh, this message translates to:
  /// **'你已經得到「護照款」光球，可以在量子化身裡換上'**
  String get passportRewardDone;

  /// No description provided for @passportRewardToast.
  ///
  /// In zh, this message translates to:
  /// **'集滿 5 座城市！你得到了「護照款」光球'**
  String get passportRewardToast;

  /// No description provided for @passportEmpty.
  ///
  /// In zh, this message translates to:
  /// **'跟平行宇宙裡其他城市的人聊天，雙方都說過話，就會在那座城市蓋一個章。只記城市和日期，不記對方是誰。'**
  String get passportEmpty;

  /// No description provided for @passportNewStamp.
  ///
  /// In zh, this message translates to:
  /// **'新的印章：{city}'**
  String passportNewStamp(String city);

  /// No description provided for @passportShare.
  ///
  /// In zh, this message translates to:
  /// **'分享護照'**
  String get passportShare;

  /// No description provided for @passportCardTitle.
  ///
  /// In zh, this message translates to:
  /// **'我的平行護照\n{count} 座城市'**
  String passportCardTitle(int count);

  /// No description provided for @passportCardShareText.
  ///
  /// In zh, this message translates to:
  /// **'我的平行護照已經蓋了 {count} 座城市的章。打開城市低語，一起走進平行宇宙。'**
  String passportCardShareText(int count);

  /// No description provided for @asmTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子集會'**
  String get asmTitle;

  /// No description provided for @asmCreateTitle.
  ///
  /// In zh, this message translates to:
  /// **'開量子集會'**
  String get asmCreateTitle;

  /// No description provided for @asmCreateIntro.
  ///
  /// In zh, this message translates to:
  /// **'你會坐進 101 旁第 3 圈的主持席，量子世界裡的人都看得到你的集會光環，可以自願加入。'**
  String get asmCreateIntro;

  /// No description provided for @asmTitleHint.
  ///
  /// In zh, this message translates to:
  /// **'集會主題（例如：一起看流星雨）'**
  String get asmTitleHint;

  /// No description provided for @asmPlanFree.
  ///
  /// In zh, this message translates to:
  /// **'本月免費場'**
  String get asmPlanFree;

  /// No description provided for @asmPlanFreeSub.
  ///
  /// In zh, this message translates to:
  /// **'30 分鐘・最多 50 人・每月一場'**
  String get asmPlanFreeSub;

  /// No description provided for @asmPlanFreeUsed.
  ///
  /// In zh, this message translates to:
  /// **'本月的免費場已經用過了'**
  String get asmPlanFreeUsed;

  /// No description provided for @asmPlan1h.
  ///
  /// In zh, this message translates to:
  /// **'1 小時'**
  String get asmPlan1h;

  /// No description provided for @asmPlan1hSub.
  ///
  /// In zh, this message translates to:
  /// **'最多 200 人'**
  String get asmPlan1hSub;

  /// No description provided for @asmPlan2h.
  ///
  /// In zh, this message translates to:
  /// **'2 小時'**
  String get asmPlan2h;

  /// No description provided for @asmPlan2hSub.
  ///
  /// In zh, this message translates to:
  /// **'最多 1000 人'**
  String get asmPlan2hSub;

  /// No description provided for @asmVoucherCount.
  ///
  /// In zh, this message translates to:
  /// **'已有 {count} 張主辦券'**
  String asmVoucherCount(int count);

  /// No description provided for @asmExtendTitle.
  ///
  /// In zh, this message translates to:
  /// **'延長集會'**
  String get asmExtendTitle;

  /// No description provided for @asmExtendHint.
  ///
  /// In zh, this message translates to:
  /// **'用一張主辦券往後延，一場最長 12 小時'**
  String get asmExtendHint;

  /// No description provided for @asmExtendPlan.
  ///
  /// In zh, this message translates to:
  /// **'+{hours} 小時 · {price}'**
  String asmExtendPlan(int hours, String price);

  /// No description provided for @asmExtended.
  ///
  /// In zh, this message translates to:
  /// **'集會已延長'**
  String get asmExtended;

  /// No description provided for @asmEndingSoon.
  ///
  /// In zh, this message translates to:
  /// **'你的集會剩不到 10 分鐘，可以在集會卡延長'**
  String get asmEndingSoon;

  /// No description provided for @asmErrTooLong.
  ///
  /// In zh, this message translates to:
  /// **'一場集會最長 12 小時'**
  String get asmErrTooLong;

  /// No description provided for @asmBuyMore.
  ///
  /// In zh, this message translates to:
  /// **'多買主辦券'**
  String get asmBuyMore;

  /// No description provided for @asmBuyMoreHint.
  ///
  /// In zh, this message translates to:
  /// **'先買起來，開場或延長時直接用'**
  String get asmBuyMoreHint;

  /// No description provided for @asmRules.
  ///
  /// In zh, this message translates to:
  /// **'一張主辦券可以開一場，或延長進行中的集會；沒用完的時間不退。主題與公告會過濾不當內容，違規會被停權。'**
  String get asmRules;

  /// No description provided for @asmStart.
  ///
  /// In zh, this message translates to:
  /// **'開始集會'**
  String get asmStart;

  /// No description provided for @asmStarted.
  ///
  /// In zh, this message translates to:
  /// **'集會開始了！'**
  String get asmStarted;

  /// No description provided for @asmVoucherReady.
  ///
  /// In zh, this message translates to:
  /// **'主辦券到了，可以開集會'**
  String get asmVoucherReady;

  /// No description provided for @asmBuyFailed.
  ///
  /// In zh, this message translates to:
  /// **'購買沒有完成，這次沒有扣款或稍後會自動補上'**
  String get asmBuyFailed;

  /// No description provided for @asmHostLine.
  ///
  /// In zh, this message translates to:
  /// **'主持人 {name} · ⬡ {code}'**
  String asmHostLine(String name, String code);

  /// No description provided for @asmJoin.
  ///
  /// In zh, this message translates to:
  /// **'加入集會'**
  String get asmJoin;

  /// No description provided for @asmJoined.
  ///
  /// In zh, this message translates to:
  /// **'你加入了集會'**
  String get asmJoined;

  /// No description provided for @asmLeave.
  ///
  /// In zh, this message translates to:
  /// **'離開集會'**
  String get asmLeave;

  /// No description provided for @asmHostPanel.
  ///
  /// In zh, this message translates to:
  /// **'主持人控制台'**
  String get asmHostPanel;

  /// No description provided for @asmAnnounceHint.
  ///
  /// In zh, this message translates to:
  /// **'發一則公告（最多 100 字）'**
  String get asmAnnounceHint;

  /// No description provided for @asmAnnounceSend.
  ///
  /// In zh, this message translates to:
  /// **'發公告'**
  String get asmAnnounceSend;

  /// No description provided for @asmAnnounced.
  ///
  /// In zh, this message translates to:
  /// **'公告已送出'**
  String get asmAnnounced;

  /// No description provided for @asmCheerTitle.
  ///
  /// In zh, this message translates to:
  /// **'量子應援：選一個光色和倒數，所有參加者的光球會在同一刻一起亮'**
  String get asmCheerTitle;

  /// No description provided for @asmCheerNow.
  ///
  /// In zh, this message translates to:
  /// **'立即'**
  String get asmCheerNow;

  /// No description provided for @asmCheerIn.
  ///
  /// In zh, this message translates to:
  /// **'{n} 秒後'**
  String asmCheerIn(int n);

  /// No description provided for @asmCheer.
  ///
  /// In zh, this message translates to:
  /// **'應援！'**
  String get asmCheer;

  /// No description provided for @asmRemoveHint.
  ///
  /// In zh, this message translates to:
  /// **'要把某人移出集會：在地圖上點那個人 →「移出集會」'**
  String get asmRemoveHint;

  /// No description provided for @asmEnd.
  ///
  /// In zh, this message translates to:
  /// **'結束集會'**
  String get asmEnd;

  /// No description provided for @asmReport.
  ///
  /// In zh, this message translates to:
  /// **'檢舉這場集會'**
  String get asmReport;

  /// No description provided for @asmErrFreeUsed.
  ///
  /// In zh, this message translates to:
  /// **'本月的免費場已經用過了'**
  String get asmErrFreeUsed;

  /// No description provided for @asmErrSeatsFull.
  ///
  /// In zh, this message translates to:
  /// **'第 3 圈的主持席都坐滿了，稍後再試'**
  String get asmErrSeatsFull;

  /// No description provided for @asmErrBlocked.
  ///
  /// In zh, this message translates to:
  /// **'主題或公告含有不適合的內容'**
  String get asmErrBlocked;

  /// No description provided for @asmErrFull.
  ///
  /// In zh, this message translates to:
  /// **'集會人數已滿'**
  String get asmErrFull;

  /// No description provided for @asmErrRemoved.
  ///
  /// In zh, this message translates to:
  /// **'你已經被移出這場集會'**
  String get asmErrRemoved;

  /// No description provided for @asmErrEnded.
  ///
  /// In zh, this message translates to:
  /// **'這場集會已經結束'**
  String get asmErrEnded;

  /// No description provided for @asmErrTooSoon.
  ///
  /// In zh, this message translates to:
  /// **'太快了，稍等一下再試'**
  String get asmErrTooSoon;

  /// No description provided for @asmErrHidden.
  ///
  /// In zh, this message translates to:
  /// **'你的帳號暫時不能開集會'**
  String get asmErrHidden;

  /// No description provided for @asmErrHosting.
  ///
  /// In zh, this message translates to:
  /// **'你正在主持另一場集會'**
  String get asmErrHosting;

  /// No description provided for @asmErrGeneric.
  ///
  /// In zh, this message translates to:
  /// **'發生錯誤，請稍後再試'**
  String get asmErrGeneric;

  /// No description provided for @asmMemorialEyebrow.
  ///
  /// In zh, this message translates to:
  /// **'量子集會紀念卡'**
  String get asmMemorialEyebrow;

  /// No description provided for @asmMemorialUnit.
  ///
  /// In zh, this message translates to:
  /// **'人'**
  String get asmMemorialUnit;

  /// No description provided for @asmMemorialTogether.
  ///
  /// In zh, this message translates to:
  /// **'一起在量子世界'**
  String get asmMemorialTogether;

  /// No description provided for @shareCardFindUs.
  ///
  /// In zh, this message translates to:
  /// **'App Store 搜 {name}'**
  String shareCardFindUs(String name);

  /// No description provided for @shareCardFindUsPlay.
  ///
  /// In zh, this message translates to:
  /// **'Google Play 搜 {name}'**
  String shareCardFindUsPlay(String name);

  /// No description provided for @asmShareCard.
  ///
  /// In zh, this message translates to:
  /// **'分享紀念卡'**
  String get asmShareCard;

  /// No description provided for @asmShareText.
  ///
  /// In zh, this message translates to:
  /// **'我們在量子世界辦了「{title}」，{count} 人一起參加。打開城市低語，下次一起來。'**
  String asmShareText(String title, int count);

  /// No description provided for @asmOpenEntry.
  ///
  /// In zh, this message translates to:
  /// **'開量子集會'**
  String get asmOpenEntry;

  /// No description provided for @asmOpenEntrySub.
  ///
  /// In zh, this message translates to:
  /// **'坐進 101 旁的主持席，辦一場全世界都能加入的集會'**
  String get asmOpenEntrySub;

  /// No description provided for @asmRemoveMember.
  ///
  /// In zh, this message translates to:
  /// **'移出集會'**
  String get asmRemoveMember;

  /// No description provided for @asmRemovedDone.
  ///
  /// In zh, this message translates to:
  /// **'已經移出集會'**
  String get asmRemovedDone;

  /// No description provided for @aiyaFriendPerk5.
  ///
  /// In zh, this message translates to:
  /// **'每月送 60 分鐘跟艾婭語音通話'**
  String get aiyaFriendPerk5;

  /// No description provided for @aiyaVoiceOn.
  ///
  /// In zh, this message translates to:
  /// **'語音朗讀：開'**
  String get aiyaVoiceOn;

  /// No description provided for @aiyaVoiceOff.
  ///
  /// In zh, this message translates to:
  /// **'語音朗讀：關'**
  String get aiyaVoiceOff;

  /// No description provided for @aiyaVoiceFriendOnly.
  ///
  /// In zh, this message translates to:
  /// **'語音朗讀是艾婭之友的功能'**
  String get aiyaVoiceFriendOnly;

  /// No description provided for @aiyaVoiceDailyMax.
  ///
  /// In zh, this message translates to:
  /// **'今天的語音朗讀用完了，明天再聽艾婭說話'**
  String get aiyaVoiceDailyMax;

  /// No description provided for @aiyaCallTooltip.
  ///
  /// In zh, this message translates to:
  /// **'跟艾婭語音通話'**
  String get aiyaCallTooltip;

  /// No description provided for @aiyaCallConsentTitle.
  ///
  /// In zh, this message translates to:
  /// **'跟艾婭語音通話'**
  String get aiyaCallConsentTitle;

  /// No description provided for @aiyaCallConsentBody.
  ///
  /// In zh, this message translates to:
  /// **'語音通話時，你的聲音會即時送到 OpenAI（美國）由 AI 處理並回應，不會附上你的身分、暱稱或位置；我們不錄音，也不保存通話內容。艾婭是 AI，回覆可能出錯，不構成專業建議。'**
  String get aiyaCallConsentBody;

  /// No description provided for @aiyaCallAgree.
  ///
  /// In zh, this message translates to:
  /// **'同意並通話'**
  String get aiyaCallAgree;

  /// No description provided for @aiyaCallConnecting.
  ///
  /// In zh, this message translates to:
  /// **'接通中…'**
  String get aiyaCallConnecting;

  /// No description provided for @aiyaCallLive.
  ///
  /// In zh, this message translates to:
  /// **'通話中 · 剩 {time}'**
  String aiyaCallLive(String time);

  /// No description provided for @aiyaHangUp.
  ///
  /// In zh, this message translates to:
  /// **'掛斷'**
  String get aiyaHangUp;

  /// No description provided for @aiyaCallEnded.
  ///
  /// In zh, this message translates to:
  /// **'通話結束'**
  String get aiyaCallEnded;

  /// No description provided for @aiyaCallTimeUp.
  ///
  /// In zh, this message translates to:
  /// **'這通已經聊了 1 小時，休息一下再打給艾婭吧'**
  String get aiyaCallTimeUp;

  /// No description provided for @aiyaCallDailyMax.
  ///
  /// In zh, this message translates to:
  /// **'今天的 2 次通話用完了，明天再打給艾婭'**
  String get aiyaCallDailyMax;

  /// No description provided for @aiyaCallMonthMax.
  ///
  /// In zh, this message translates to:
  /// **'這個月的通話次數用完了，下個月再打給艾婭'**
  String get aiyaCallMonthMax;

  /// No description provided for @aiyaCallResting.
  ///
  /// In zh, this message translates to:
  /// **'艾婭的語音線路今天太忙了，晚一點再試'**
  String get aiyaCallResting;

  /// No description provided for @aiyaCallMicDenied.
  ///
  /// In zh, this message translates to:
  /// **'要允許麥克風才能跟艾婭通話，可以到手機設定打開'**
  String get aiyaCallMicDenied;

  /// No description provided for @aiyaCallFailed.
  ///
  /// In zh, this message translates to:
  /// **'接不通，請稍後再試'**
  String get aiyaCallFailed;

  /// No description provided for @aiyaCallsLeft.
  ///
  /// In zh, this message translates to:
  /// **'今天還能通話 {today} 次 · 本月 {month} 次'**
  String aiyaCallsLeft(int today, int month);

  /// No description provided for @aiyaCallIdle.
  ///
  /// In zh, this message translates to:
  /// **'太久沒說話，通話先掛斷了'**
  String get aiyaCallIdle;

  /// No description provided for @aiyaCallMute.
  ///
  /// In zh, this message translates to:
  /// **'靜音'**
  String get aiyaCallMute;

  /// No description provided for @aiyaCallUnmute.
  ///
  /// In zh, this message translates to:
  /// **'取消靜音'**
  String get aiyaCallUnmute;

  /// No description provided for @aiyaCallPurchased.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {minutes} 分鐘通話時間'**
  String aiyaCallPurchased(int minutes);

  /// No description provided for @aiyaCallOutOfTime.
  ///
  /// In zh, this message translates to:
  /// **'通話時間用完了'**
  String get aiyaCallOutOfTime;

  /// No description provided for @aiyaCallPacksTitle.
  ///
  /// In zh, this message translates to:
  /// **'跟艾婭語音通話'**
  String get aiyaCallPacksTitle;

  /// No description provided for @aiyaCallPacksBody.
  ///
  /// In zh, this message translates to:
  /// **'用說的跟艾婭聊天，就像打電話一樣。買通話時間就能打，艾婭之友每月還送 60 分鐘。'**
  String get aiyaCallPacksBody;

  /// No description provided for @aiyaCallPackMinutes.
  ///
  /// In zh, this message translates to:
  /// **'{minutes} 分鐘'**
  String aiyaCallPackMinutes(int minutes);

  /// No description provided for @aiyaCallFriendOption.
  ///
  /// In zh, this message translates to:
  /// **'成為艾婭之友（每月送 60 分鐘）'**
  String get aiyaCallFriendOption;

  /// No description provided for @aiyaCallTextInstead.
  ///
  /// In zh, this message translates to:
  /// **'先用文字聊'**
  String get aiyaCallTextInstead;

  /// No description provided for @aiyaCallPackNote.
  ///
  /// In zh, this message translates to:
  /// **'通話時間不會過期，依實際通話秒數扣除。消耗型商品無法恢復購買。'**
  String get aiyaCallPackNote;

  /// No description provided for @aiyaCallMinutesLeft.
  ///
  /// In zh, this message translates to:
  /// **'通話時間剩 {n} 分鐘'**
  String aiyaCallMinutesLeft(int n);

  /// No description provided for @asmQ2Section.
  ///
  /// In zh, this message translates to:
  /// **'Q2 語音直播（主持席在第 2 圈）'**
  String get asmQ2Section;

  /// No description provided for @asmQ2Intro.
  ///
  /// In zh, this message translates to:
  /// **'Q3 的全部功能，再加上語音直播與提問：你可以對著所有參加者講話，邀請舉手的人上台，大家用文字提問、按讚。'**
  String get asmQ2Intro;

  /// No description provided for @asmPlanQ2_1h.
  ///
  /// In zh, this message translates to:
  /// **'Q2 · 1 小時'**
  String get asmPlanQ2_1h;

  /// No description provided for @asmPlanQ2_1hSub.
  ///
  /// In zh, this message translates to:
  /// **'最多 200 人，語音直播＋提問'**
  String get asmPlanQ2_1hSub;

  /// No description provided for @asmPlanQ2_2h.
  ///
  /// In zh, this message translates to:
  /// **'Q2 · 2 小時'**
  String get asmPlanQ2_2h;

  /// No description provided for @asmPlanQ2_2hSub.
  ///
  /// In zh, this message translates to:
  /// **'最多 1000 人，語音直播＋提問'**
  String get asmPlanQ2_2hSub;

  /// No description provided for @asmErrQ2Unavailable.
  ///
  /// In zh, this message translates to:
  /// **'語音直播暫時沒有開放'**
  String get asmErrQ2Unavailable;

  /// No description provided for @asmQ2JoinHint.
  ///
  /// In zh, this message translates to:
  /// **'加入後就能收聽語音直播、舉手和提問'**
  String get asmQ2JoinHint;

  /// No description provided for @asmLiveOn.
  ///
  /// In zh, this message translates to:
  /// **'直播中'**
  String get asmLiveOn;

  /// No description provided for @asmLiveConnecting.
  ///
  /// In zh, this message translates to:
  /// **'連線中…'**
  String get asmLiveConnecting;

  /// No description provided for @asmLiveError.
  ///
  /// In zh, this message translates to:
  /// **'直播連不上'**
  String get asmLiveError;

  /// No description provided for @asmLiveOff.
  ///
  /// In zh, this message translates to:
  /// **'還沒連上直播'**
  String get asmLiveOff;

  /// No description provided for @asmLiveStage.
  ///
  /// In zh, this message translates to:
  /// **'台上：{names}'**
  String asmLiveStage(String names);

  /// No description provided for @asmLiveMicOn.
  ///
  /// In zh, this message translates to:
  /// **'開麥克風'**
  String get asmLiveMicOn;

  /// No description provided for @asmLiveMicOff.
  ///
  /// In zh, this message translates to:
  /// **'關麥克風'**
  String get asmLiveMicOff;

  /// No description provided for @asmLiveHandUp.
  ///
  /// In zh, this message translates to:
  /// **'舉手'**
  String get asmLiveHandUp;

  /// No description provided for @asmLiveHandDown.
  ///
  /// In zh, this message translates to:
  /// **'放下手'**
  String get asmLiveHandDown;

  /// No description provided for @asmLiveMute.
  ///
  /// In zh, this message translates to:
  /// **'靜音直播'**
  String get asmLiveMute;

  /// No description provided for @asmLiveUnmute.
  ///
  /// In zh, this message translates to:
  /// **'取消靜音'**
  String get asmLiveUnmute;

  /// No description provided for @asmLiveMusicMode.
  ///
  /// In zh, this message translates to:
  /// **'音樂模式'**
  String get asmLiveMusicMode;

  /// No description provided for @asmLiveMusicHint.
  ///
  /// In zh, this message translates to:
  /// **'音質較高、不降噪，給你自己演奏或播放自己擁有權利的音樂。不能播放沒有授權的市售歌曲。'**
  String get asmLiveMusicHint;

  /// No description provided for @asmLiveSpeakers.
  ///
  /// In zh, this message translates to:
  /// **'台上來賓'**
  String get asmLiveSpeakers;

  /// No description provided for @asmLiveMuteGuest.
  ///
  /// In zh, this message translates to:
  /// **'禁音'**
  String get asmLiveMuteGuest;

  /// No description provided for @asmLiveOffStage.
  ///
  /// In zh, this message translates to:
  /// **'請下台'**
  String get asmLiveOffStage;

  /// No description provided for @asmLiveHands.
  ///
  /// In zh, this message translates to:
  /// **'{count} 人舉手'**
  String asmLiveHands(int count);

  /// No description provided for @asmLiveInvite.
  ///
  /// In zh, this message translates to:
  /// **'邀請上台'**
  String get asmLiveInvite;

  /// No description provided for @asmLiveNoRecording.
  ///
  /// In zh, this message translates to:
  /// **'直播不錄音，也不保存聲音。'**
  String get asmLiveNoRecording;

  /// No description provided for @asmLiveOnStage.
  ///
  /// In zh, this message translates to:
  /// **'主持人邀你上台了，可以開麥克風講話'**
  String get asmLiveOnStage;

  /// No description provided for @asmLiveMicDenied.
  ///
  /// In zh, this message translates to:
  /// **'沒有麥克風權限，只能收聽。可以到系統設定開啟。'**
  String get asmLiveMicDenied;

  /// No description provided for @asmLiveStageFull.
  ///
  /// In zh, this message translates to:
  /// **'台上已經有 3 位來賓'**
  String get asmLiveStageFull;

  /// No description provided for @asmLiveGone.
  ///
  /// In zh, this message translates to:
  /// **'對方已經離開集會'**
  String get asmLiveGone;

  /// No description provided for @asmAskOpen.
  ///
  /// In zh, this message translates to:
  /// **'提問'**
  String get asmAskOpen;

  /// No description provided for @asmAskTitle.
  ///
  /// In zh, this message translates to:
  /// **'提問'**
  String get asmAskTitle;

  /// No description provided for @asmAskHint.
  ///
  /// In zh, this message translates to:
  /// **'送出問題，大家可以按讚，讚多的會排在前面。主持人會挑題回答。'**
  String get asmAskHint;

  /// No description provided for @asmAskHostHint.
  ///
  /// In zh, this message translates to:
  /// **'大家的問題依讚數排序。可以標成已回答，或隱藏不適當的問題。'**
  String get asmAskHostHint;

  /// No description provided for @asmAskInput.
  ///
  /// In zh, this message translates to:
  /// **'想問主持人什麼？（最多 80 字）'**
  String get asmAskInput;

  /// No description provided for @asmAskSend.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get asmAskSend;

  /// No description provided for @asmAskSent.
  ///
  /// In zh, this message translates to:
  /// **'問題已送出'**
  String get asmAskSent;

  /// No description provided for @asmAskEmpty.
  ///
  /// In zh, this message translates to:
  /// **'還沒有人提問'**
  String get asmAskEmpty;

  /// No description provided for @asmAskAnswered.
  ///
  /// In zh, this message translates to:
  /// **'標成已回答'**
  String get asmAskAnswered;

  /// No description provided for @asmAskReopen.
  ///
  /// In zh, this message translates to:
  /// **'改回未回答'**
  String get asmAskReopen;

  /// No description provided for @asmAskHide.
  ///
  /// In zh, this message translates to:
  /// **'隱藏'**
  String get asmAskHide;

  /// No description provided for @asmAskTooMany.
  ///
  /// In zh, this message translates to:
  /// **'這場你已經問了 5 題'**
  String get asmAskTooMany;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'艾婭今日一句'**
  String get widgetAiyaTitle;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'收件匣'**
  String get widgetInboxTitle;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'微光'**
  String get widgetGlimmers;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'目前沒有新的訊息'**
  String get widgetInboxEmpty;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'今晚的城市很安靜'**
  String get widgetQuiet;

  /// Home-screen widget text
  ///
  /// In zh, this message translates to:
  /// **'打開 App 打卡，看看城市的心情'**
  String get widgetNoCity;

  /// No description provided for @guideS17L17.
  ///
  /// In zh, this message translates to:
  /// **'Q2 語音直播：開量子集會時選「Q2 · 1 小時」（最多 200 人）或「Q2 · 2 小時」（最多 1000 人），主持席在 101 旁第 2 圈。除了量子集會原有的功能，主持人可以用語音對所有參加者直播、邀請舉手的人上台說話；參加者可以收聽、舉手、用文字提問和按讚。直播不錄音，背景音樂只能用自己有權使用的。'**
  String get guideS17L17;

  /// No description provided for @guideS20Title.
  ///
  /// In zh, this message translates to:
  /// **'17. 桌面小工具'**
  String get guideS20Title;

  /// No description provided for @guideS20L1.
  ///
  /// In zh, this message translates to:
  /// **'三個小工具：「城市心情天氣」顯示你上次打卡的城市今晚的匿名心情比例（少於 10 人時只顯示「城市很安靜」）；「艾婭今日一句」早上、下午、晚上、深夜各換一句；「收件匣」顯示等你的微光、禮物與低語穿越的數量。'**
  String get guideS20L1;

  /// No description provided for @guideS20L2.
  ///
  /// In zh, this message translates to:
  /// **'加入方式：先在 App 裡打卡一次，小工具才知道你在哪座城市。iPhone：長按桌面空白處 → 左上角「＋」→ 搜尋「城市低語」；Android：長按桌面空白處 →「小工具」→ 找到「城市低語」。'**
  String get guideS20L2;

  /// No description provided for @guideS20L3.
  ///
  /// In zh, this message translates to:
  /// **'小工具不讀定位，也不會替你打卡，只記得你上次自己打卡的城市；收件匣只顯示數字，不會把任何人的名字或訊息放在桌面上。資料大約每 30 分鐘更新一次，點小工具就會打開 App。'**
  String get guideS20L3;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'es',
    'hi',
    'id',
    'ja',
    'ko',
    'ms',
    'pt',
    'th',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'pt':
      return AppLocalizationsPt();
    case 'th':
      return AppLocalizationsTh();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
