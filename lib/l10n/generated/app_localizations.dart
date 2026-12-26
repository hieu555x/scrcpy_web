import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Scrcpy Web — Android Control from Browser'**
  String get appTitle;

  /// No description provided for @appTitleShort.
  ///
  /// In en, this message translates to:
  /// **'Scrcpy Web'**
  String get appTitleShort;

  /// No description provided for @connectDevice.
  ///
  /// In en, this message translates to:
  /// **'Connect Device'**
  String get connectDevice;

  /// No description provided for @connectDeviceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Connect a new Android device'**
  String get connectDeviceTooltip;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle light/dark mode'**
  String get toggleTheme;

  /// No description provided for @deviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Device {n}'**
  String deviceLabel(Object n);

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'CONNECTED'**
  String get statusConnected;

  /// No description provided for @statusConnecting.
  ///
  /// In en, this message translates to:
  /// **'CONNECTING'**
  String get statusConnecting;

  /// No description provided for @statusError.
  ///
  /// In en, this message translates to:
  /// **'ERROR'**
  String get statusError;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'DISCONNECTED'**
  String get statusDisconnected;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back (Esc)'**
  String get backTooltip;

  /// No description provided for @homeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Home (middle click)'**
  String get homeTooltip;

  /// No description provided for @appsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open apps list'**
  String get appsTooltip;

  /// No description provided for @muteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle mute'**
  String get muteTooltip;

  /// No description provided for @unmuteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmuteTooltip;

  /// No description provided for @disconnectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Disconnect device'**
  String get disconnectTooltip;

  /// No description provided for @screenshotTooltip.
  ///
  /// In en, this message translates to:
  /// **'Take screenshot'**
  String get screenshotTooltip;

  /// No description provided for @shortcutsHint.
  ///
  /// In en, this message translates to:
  /// **'Esc = Back  ·  Right-click = Back  ·  Middle-click = Home'**
  String get shortcutsHint;

  /// No description provided for @emptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Plug in your phone to start'**
  String get emptyTitle;

  /// No description provided for @emptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mirror your screen, forward audio, and control Android right in your browser via WebUSB.'**
  String get emptySubtitle;

  /// No description provided for @step1Title.
  ///
  /// In en, this message translates to:
  /// **'Enable USB debugging'**
  String get step1Title;

  /// No description provided for @step1Desc.
  ///
  /// In en, this message translates to:
  /// **'In Settings > Developer options on your phone'**
  String get step1Desc;

  /// No description provided for @step2Title.
  ///
  /// In en, this message translates to:
  /// **'Plug in data cable'**
  String get step2Title;

  /// No description provided for @step2Desc.
  ///
  /// In en, this message translates to:
  /// **'Use a USB cable that supports data transfer, not just charging'**
  String get step2Desc;

  /// No description provided for @step3Title.
  ///
  /// In en, this message translates to:
  /// **'Select device in browser'**
  String get step3Title;

  /// No description provided for @step3Desc.
  ///
  /// In en, this message translates to:
  /// **'Press Connect Device, then select your phone in the USB permission dialog'**
  String get step3Desc;

  /// No description provided for @unsupportedPlatform.
  ///
  /// In en, this message translates to:
  /// **'This feature is only available on web browsers'**
  String get unsupportedPlatform;

  /// No description provided for @connectOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Options'**
  String get connectOptionsTitle;

  /// No description provided for @connectOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure before connecting'**
  String get connectOptionsSubtitle;

  /// No description provided for @connectOptionsPanelSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure before connecting — auto-saved to localStorage'**
  String get connectOptionsPanelSubtitle;

  /// No description provided for @optionsPanelCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get optionsPanelCancel;

  /// No description provided for @resetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetDefaults;

  /// No description provided for @resetDefaultsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetDefaultsTooltip;

  /// No description provided for @sectionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get sectionVideo;

  /// No description provided for @sectionAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get sectionAudio;

  /// No description provided for @sectionScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get sectionScreen;

  /// No description provided for @sectionCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get sectionCamera;

  /// No description provided for @labelVideoEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable video'**
  String get labelVideoEnable;

  /// No description provided for @descVideoEnable.
  ///
  /// In en, this message translates to:
  /// **'Video stream from phone'**
  String get descVideoEnable;

  /// No description provided for @labelResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get labelResolution;

  /// No description provided for @resolutionDefault.
  ///
  /// In en, this message translates to:
  /// **'Default (1600)'**
  String get resolutionDefault;

  /// No description provided for @resolutionOriginal.
  ///
  /// In en, this message translates to:
  /// **'Device native'**
  String get resolutionOriginal;

  /// No description provided for @resolutionCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get resolutionCustom;

  /// No description provided for @labelCustomSize.
  ///
  /// In en, this message translates to:
  /// **'Custom size'**
  String get labelCustomSize;

  /// No description provided for @labelVideoBitrate.
  ///
  /// In en, this message translates to:
  /// **'Video bitrate'**
  String get labelVideoBitrate;

  /// No description provided for @labelMaxFps.
  ///
  /// In en, this message translates to:
  /// **'Max FPS'**
  String get labelMaxFps;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @labelAudioEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable audio'**
  String get labelAudioEnable;

  /// No description provided for @descAudioEnable.
  ///
  /// In en, this message translates to:
  /// **'Play audio from phone'**
  String get descAudioEnable;

  /// No description provided for @labelAudioCodec.
  ///
  /// In en, this message translates to:
  /// **'Audio codec'**
  String get labelAudioCodec;

  /// No description provided for @labelAudioBitrate.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate'**
  String get labelAudioBitrate;

  /// No description provided for @labelAudioSource.
  ///
  /// In en, this message translates to:
  /// **'Audio source'**
  String get labelAudioSource;

  /// No description provided for @audioSourceSpeaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker output'**
  String get audioSourceSpeaker;

  /// No description provided for @audioSourcePlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get audioSourcePlayback;

  /// No description provided for @audioSourceMic.
  ///
  /// In en, this message translates to:
  /// **'Mic'**
  String get audioSourceMic;

  /// No description provided for @audioSourceMicCamcorder.
  ///
  /// In en, this message translates to:
  /// **'Mic camcorder'**
  String get audioSourceMicCamcorder;

  /// No description provided for @labelControl.
  ///
  /// In en, this message translates to:
  /// **'Control'**
  String get labelControl;

  /// No description provided for @descControl.
  ///
  /// In en, this message translates to:
  /// **'Mouse / keyboard'**
  String get descControl;

  /// No description provided for @labelClipboard.
  ///
  /// In en, this message translates to:
  /// **'Clipboard sync'**
  String get labelClipboard;

  /// No description provided for @descClipboard.
  ///
  /// In en, this message translates to:
  /// **'Two-way copy/paste'**
  String get descClipboard;

  /// No description provided for @labelStayAwake.
  ///
  /// In en, this message translates to:
  /// **'Stay awake'**
  String get labelStayAwake;

  /// No description provided for @descStayAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep phone screen on while connected'**
  String get descStayAwake;

  /// No description provided for @labelShowTouches.
  ///
  /// In en, this message translates to:
  /// **'Show touches'**
  String get labelShowTouches;

  /// No description provided for @descShowTouches.
  ///
  /// In en, this message translates to:
  /// **'Show touch indicators while controlling'**
  String get descShowTouches;

  /// No description provided for @labelRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get labelRotation;

  /// No description provided for @labelCameraMirror.
  ///
  /// In en, this message translates to:
  /// **'Camera mirroring'**
  String get labelCameraMirror;

  /// No description provided for @descCameraMirror.
  ///
  /// In en, this message translates to:
  /// **'Show rear camera'**
  String get descCameraMirror;

  /// No description provided for @localeLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get localeLabel;

  /// No description provided for @localeEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get localeEnglish;

  /// No description provided for @localeVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get localeVietnamese;

  /// No description provided for @zoomStageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Enlarge screen'**
  String get zoomStageTooltip;

  /// No description provided for @unzoomStageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shrink screen'**
  String get unzoomStageTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
