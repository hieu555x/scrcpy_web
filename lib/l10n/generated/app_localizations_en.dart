// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Scrcpy Web — Android Control from Browser';

  @override
  String get appTitleShort => 'Scrcpy Web';

  @override
  String get connectDevice => 'Connect Device';

  @override
  String get connectDeviceTooltip => 'Connect a new Android device';

  @override
  String get toggleTheme => 'Toggle light/dark mode';

  @override
  String deviceLabel(Object n) {
    return 'Device $n';
  }

  @override
  String get statusConnected => 'CONNECTED';

  @override
  String get statusConnecting => 'CONNECTING';

  @override
  String get statusError => 'ERROR';

  @override
  String get statusDisconnected => 'DISCONNECTED';

  @override
  String get backTooltip => 'Back (Esc)';

  @override
  String get homeTooltip => 'Home (middle click)';

  @override
  String get appsTooltip => 'Open apps list';

  @override
  String get muteTooltip => 'Toggle mute';

  @override
  String get unmuteTooltip => 'Unmute';

  @override
  String get disconnectTooltip => 'Disconnect device';

  @override
  String get screenshotTooltip => 'Take screenshot';

  @override
  String get shortcutsHint =>
      'Esc = Back  ·  Right-click = Back  ·  Middle-click = Home';

  @override
  String get emptyTitle => 'Plug in your phone to start';

  @override
  String get emptySubtitle =>
      'Mirror your screen, forward audio, and control Android right in your browser via WebUSB.';

  @override
  String get step1Title => 'Enable USB debugging';

  @override
  String get step1Desc => 'In Settings > Developer options on your phone';

  @override
  String get step2Title => 'Plug in data cable';

  @override
  String get step2Desc =>
      'Use a USB cable that supports data transfer, not just charging';

  @override
  String get step3Title => 'Select device in browser';

  @override
  String get step3Desc =>
      'Press Connect Device, then select your phone in the USB permission dialog';

  @override
  String get unsupportedPlatform =>
      'This feature is only available on web browsers';

  @override
  String get connectOptionsTitle => 'Connect Options';

  @override
  String get connectOptionsSubtitle => 'Configure before connecting';

  @override
  String get connectOptionsPanelSubtitle =>
      'Configure before connecting — auto-saved to localStorage';

  @override
  String get optionsPanelCancel => 'Cancel';

  @override
  String get resetDefaults => 'Reset to defaults';

  @override
  String get resetDefaultsTooltip => 'Reset to defaults';

  @override
  String get sectionVideo => 'Video';

  @override
  String get sectionAudio => 'Audio';

  @override
  String get sectionScreen => 'Screen';

  @override
  String get sectionCamera => 'Camera';

  @override
  String get labelVideoEnable => 'Enable video';

  @override
  String get descVideoEnable => 'Video stream from phone';

  @override
  String get labelResolution => 'Resolution';

  @override
  String get resolutionDefault => 'Default (1600)';

  @override
  String get resolutionOriginal => 'Device native';

  @override
  String get resolutionCustom => 'Custom';

  @override
  String get labelCustomSize => 'Custom size';

  @override
  String get labelVideoBitrate => 'Video bitrate';

  @override
  String get labelMaxFps => 'Max FPS';

  @override
  String get unlimited => 'Unlimited';

  @override
  String get labelAudioEnable => 'Enable audio';

  @override
  String get descAudioEnable => 'Play audio from phone';

  @override
  String get labelAudioCodec => 'Audio codec';

  @override
  String get labelAudioBitrate => 'Audio bitrate';

  @override
  String get labelAudioSource => 'Audio source';

  @override
  String get audioSourceSpeaker => 'Speaker output';

  @override
  String get audioSourcePlayback => 'Playback';

  @override
  String get audioSourceMic => 'Mic';

  @override
  String get audioSourceMicCamcorder => 'Mic camcorder';

  @override
  String get labelControl => 'Control';

  @override
  String get descControl => 'Mouse / keyboard';

  @override
  String get labelClipboard => 'Clipboard sync';

  @override
  String get descClipboard => 'Two-way copy/paste';

  @override
  String get labelStayAwake => 'Stay awake';

  @override
  String get descStayAwake => 'Keep phone screen on while connected';

  @override
  String get labelShowTouches => 'Show touches';

  @override
  String get descShowTouches => 'Show touch indicators while controlling';

  @override
  String get labelRotation => 'Rotation';

  @override
  String get labelCameraMirror => 'Camera mirroring';

  @override
  String get descCameraMirror => 'Show rear camera';

  @override
  String get localeLabel => 'Language';

  @override
  String get localeEnglish => 'English';

  @override
  String get localeVietnamese => 'Tiếng Việt';

  @override
  String get zoomStageTooltip => 'Enlarge screen';

  @override
  String get unzoomStageTooltip => 'Shrink screen';
}
