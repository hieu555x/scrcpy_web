// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Scrcpy Web — Điều khiển Android từ trình duyệt';

  @override
  String get appTitleShort => 'Scrcpy Web';

  @override
  String get connectDevice => 'Kết nối thiết bị';

  @override
  String get connectDeviceTooltip => 'Kết nối thiết bị Android mới';

  @override
  String get toggleTheme => 'Chuyển sáng/tối';

  @override
  String deviceLabel(Object n) {
    return 'Thiết bị $n';
  }

  @override
  String get statusConnected => 'ĐÃ KẾT NỐI';

  @override
  String get statusConnecting => 'ĐANG KẾT NỐI';

  @override
  String get statusError => 'LỖI';

  @override
  String get statusDisconnected => 'CHƯA KẾT NỐI';

  @override
  String get backTooltip => 'Back (Esc)';

  @override
  String get homeTooltip => 'Home (chuột giữa)';

  @override
  String get appsTooltip => 'Mở danh sách ứng dụng';

  @override
  String get muteTooltip => 'Tắt tiếng';

  @override
  String get unmuteTooltip => 'Bật tiếng';

  @override
  String get disconnectTooltip => 'Ngắt kết nối thiết bị';

  @override
  String get screenshotTooltip => 'Chụp màn hình';

  @override
  String get shortcutsHint =>
      'Esc = Back  ·  Chuột phải = Back  ·  Chuột giữa = Home';

  @override
  String get emptyTitle => 'Cắm điện thoại để bắt đầu';

  @override
  String get emptySubtitle =>
      'Mirror màn hình, truyền âm thanh và điều khiển Android ngay trong trình duyệt qua WebUSB.';

  @override
  String get step1Title => 'Bật Gỡ lỗi USB';

  @override
  String get step1Desc =>
      'Trong Cài đặt > Tuỳ chọn nhà phát triển trên điện thoại';

  @override
  String get step2Title => 'Cắm cáp dữ liệu';

  @override
  String get step2Desc =>
      'Dùng cáp USB hỗ trợ truyền dữ liệu, không phải cáp sạc thường';

  @override
  String get step3Title => 'Chọn thiết bị trong trình duyệt';

  @override
  String get step3Desc =>
      'Nhấn Kết nối thiết bị rồi chọn máy trong hộp thoại quyền USB';

  @override
  String get unsupportedPlatform =>
      'Tính năng này chỉ khả dụng trên trình duyệt web';

  @override
  String get connectOptionsTitle => 'Tùy chọn kết nối';

  @override
  String get connectOptionsSubtitle => 'Cấu hình trước khi kết nối';

  @override
  String get connectOptionsPanelSubtitle =>
      'Cấu hình trước khi kết nối — tự lưu vào localStorage';

  @override
  String get optionsPanelCancel => 'Hủy';

  @override
  String get resetDefaults => 'Đặt lại mặc định';

  @override
  String get resetDefaultsTooltip => 'Đặt lại mặc định';

  @override
  String get sectionVideo => 'Video';

  @override
  String get sectionAudio => 'Âm thanh';

  @override
  String get sectionScreen => 'Màn hình';

  @override
  String get sectionCamera => 'Camera';

  @override
  String get labelVideoEnable => 'Bật video';

  @override
  String get descVideoEnable => 'Luồng video từ điện thoại';

  @override
  String get labelResolution => 'Độ phân giải';

  @override
  String get resolutionDefault => 'Mặc định (1600)';

  @override
  String get resolutionOriginal => 'Theo thiết bị';

  @override
  String get resolutionCustom => 'Tùy chỉnh';

  @override
  String get labelCustomSize => 'Kích thước tùy chỉnh';

  @override
  String get labelVideoBitrate => 'Video bitrate';

  @override
  String get labelMaxFps => 'FPS tối đa';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String get labelAudioEnable => 'Bật âm thanh';

  @override
  String get descAudioEnable => 'Phát âm thanh từ điện thoại';

  @override
  String get labelAudioCodec => 'Audio codec';

  @override
  String get labelAudioBitrate => 'Audio bitrate';

  @override
  String get labelAudioSource => 'Nguồn âm thanh';

  @override
  String get audioSourceSpeaker => 'Loa';

  @override
  String get audioSourcePlayback => 'Playback';

  @override
  String get audioSourceMic => 'Mic';

  @override
  String get audioSourceMicCamcorder => 'Mic camcorder';

  @override
  String get labelControl => 'Điều khiển';

  @override
  String get descControl => 'Chuột / bàn phím';

  @override
  String get labelClipboard => 'Clipboard sync';

  @override
  String get descClipboard => 'Sao chép/dán 2 chiều';

  @override
  String get labelStayAwake => 'Stay awake';

  @override
  String get descStayAwake => 'Giữ màn hình điện thoại sáng';

  @override
  String get labelShowTouches => 'Hiển thị điểm chạm';

  @override
  String get descShowTouches => 'Hiện vết chạm khi điều khiển';

  @override
  String get labelRotation => 'Xoay màn hình';

  @override
  String get labelCameraMirror => 'Camera mirroring';

  @override
  String get descCameraMirror => 'Hiển thị camera sau';

  @override
  String get localeLabel => 'Ngôn ngữ';

  @override
  String get localeEnglish => 'English';

  @override
  String get localeVietnamese => 'Tiếng Việt';

  @override
  String get zoomStageTooltip => 'Phóng to màn hình';

  @override
  String get unzoomStageTooltip => 'Thu nhỏ màn hình';
}
