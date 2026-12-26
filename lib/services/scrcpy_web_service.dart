import 'dart:js_interop';
import 'dart:ui_web' as ui;

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

import '../models/scrcpy_options.dart';
import '../models/scrcpy_state.dart';
import 'scrcpy_service.dart';

/// Một phiên kết nối trên web: một iframe scrcpy_frame.html riêng,
/// được gắn vào container HTML dùng chung (xem [ScrcpyWebService]).
class ScrcpyWebSession implements ScrcpySession {
  @override
  final String id;

  @override
  final String viewType;

  final web.HTMLIFrameElement iframe;

  @override
  final ValueNotifier<ScrcpyState> state = ValueNotifier<ScrcpyState>(
    ScrcpyState.disconnected,
  );

  ScrcpyOptions options;

  ScrcpyWebSession({
    required this.id,
    required this.viewType,
    required this.iframe,
    this.options = ScrcpyOptions.defaults,
  });

  @override
  void sendKeyEvent(String key) {
    _postToFrame({'type': 'keyEvent', 'key': key});
  }

  @override
  void disconnect() {
    _postToFrame({'type': 'disconnect'});
  }

  @override
  void setTheme(String mode) {
    _postToFrame({'type': 'theme', 'mode': mode});
  }

  @override
  void setMuted(bool muted) {
    _postToFrame({'type': 'setMuted', 'muted': muted});
  }

  @override
  void setLocale(String locale) {
    _postToFrame({'type': 'locale', 'locale': locale});
  }

  @override
  void takeScreenshot() {
    _postToFrame({'type': 'screenshot'});
  }

  void _postToFrame(Map<String, Object> message) {
    final web.Window? frameWindow = iframe.contentWindow;
    if (frameWindow == null) return;
    // TargetOrigin cụ thể thay vì '*'.
    frameWindow.postMessage(message.jsify()!, web.window.location.origin.toJS);
  }
}

/// Web implementation: TẤT CẢ các iframe được gắn vào MỘT thẻ <div> container
/// duy nhất đăng ký làm platform view. Layout được điều khiển thuần bằng CSS
/// (`layout-tabs`: một iframe toàn màn hình · `layout-grid`: chia cột cạnh
/// nhau) — iframe không bao giờ bị Flutter tháo/gắn lại nên kết nối
/// USB/scrcpy luôn được giữ nguyên khi chuyển đổi bố cục.
class ScrcpyWebService implements ScrcpyService {
  static final ScrcpyWebService instance = ScrcpyWebService._();

  factory ScrcpyWebService() => instance;

  ScrcpyWebService._();

  final Map<String, ScrcpyWebSession> _sessions = {};
  int _nextId = 0;
  bool _listening = false;
  bool _registered = false;

  late final web.HTMLDivElement _host = _createHost();

  /// Nút phóng to stage — phần tử DOM thật nằm trong host, nổi trên các
  /// iframe (z-index) nên nhận được click: Flutter canvas nằm DƯỚI platform
  /// view nên widget Flutter vẽ trên vùng iframe không bao giờ nhận sự kiện.
  late final web.HTMLButtonElement _zoomButton = _createZoomButton();

  web.HTMLDivElement _createHost() {
    final host = web.document.createElement('div') as web.HTMLDivElement
      ..className = 'scrcpy-frame-host layout-tabs';
    _injectStyles();
    host.append(_zoomButton);
    return host;
  }

  void _injectStyles() {
    final style = web.document.createElement('style') as web.HTMLStyleElement;
    style.textContent = '''
.scrcpy-frame-host { position: relative; width: 100%; height: 100%; }
.scrcpy-frame-host .scrcpy-frame { display: block; width: 100%; height: 100%; border: none; background: #000; }
.scrcpy-frame-host.layout-tabs .scrcpy-frame { display: none; }
.scrcpy-frame-host.layout-tabs .scrcpy-frame.active { display: block; }
.scrcpy-frame-host.layout-grid { display: flex; flex-direction: row; }
.scrcpy-frame-host.layout-grid .scrcpy-frame { flex: 1 1 0%; min-width: 0; border-right: 1px solid rgba(128, 128, 128, 0.35); }
.scrcpy-frame-host.layout-grid .scrcpy-frame:last-child { border-right: none; }
.scrcpy-zoom-btn { position: absolute; right: 12px; bottom: 12px; z-index: 10; width: 40px; height: 40px; padding: 0; display: flex; align-items: center; justify-content: center; border: none; border-radius: 999px; background: rgba(30, 39, 34, 0.9); color: #9aa49a; cursor: pointer; transition: filter 0.15s, transform 0.1s; }
.scrcpy-zoom-btn:hover { filter: brightness(1.2); }
.scrcpy-zoom-btn:active { transform: translateY(1px); }
.scrcpy-zoom-btn.light { background: rgba(238, 241, 236, 0.9); color: #4a544d; }
.scrcpy-zoom-btn svg { display: block; }
''';
    web.document.head?.append(style);
  }

  void _ensureRegistered() {
    if (_registered) return;
    _registered = true;
    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      kScrcpyHostViewType,
      (int viewId) => _host,
    );
  }

  @override
  void Function(ScrcpySession session, ScrcpyState state)? onStateChanged;

  @override
  void Function(ScrcpySession session, bool muted)? onMuteStateChanged;

  @override
  void Function()? onConnectPressed;

  @override
  void Function()? onZoomToggled;

  /// Locale hiện tại để gửi xuống iframe khi tạo session mới.
  String _locale = 'vi';

  /// Cập nhật locale và gửi xuống tất cả iframe đang mở.
  @override
  void setLocale(String locale) {
    _locale = locale;
    for (final session in _sessions.values) {
      session._postToFrame({'type': 'locale', 'locale': locale});
    }
  }

  @override
  void setTheme(String mode) {
    _zoomButton.classList.toggle('light', mode == 'light');
    for (final session in _sessions.values) {
      session.setTheme(mode);
    }
  }

  @override
  void setZoomed(bool zoomed) {
    // package:web: innerHTML là JSAny → cần chuyển String sang JSString.
    _zoomButton.innerHTML = (zoomed ? _svgCollapse : _svgExpand).toJS;
  }

  @override
  void setZoomTooltip(String tooltip) {
    _zoomButton.title = tooltip;
    _zoomButton.setAttribute('aria-label', tooltip);
  }

  web.HTMLButtonElement _createZoomButton() {
    final button = web.HTMLButtonElement()
      ..className = 'scrcpy-zoom-btn'
      ..type = 'button'
      ..innerHTML = _svgExpand.toJS;
    button.addEventListener(
      'click',
      ((web.Event event) {
        onZoomToggled?.call();
      }).toJS,
    );
    return button;
  }

  // Icon bracket kiểu Material fullscreen, vẽ bằng SVG stroke để không phụ
  // thuộc font icon: expand = góc hướng ra ngoài, collapse = góc hướng vào.
  static const String _svgAttrs =
      'viewBox="0 0 24 24" width="20" height="20" fill="none" '
      'stroke="currentColor" stroke-width="2" '
      'stroke-linecap="round" stroke-linejoin="round"';

  static const String _svgExpand =
      '<svg $_svgAttrs><path d="M4 9V4h5M15 4h5v5M20 15v5h-5M9 20H4v-5"/></svg>';
  static const String _svgCollapse =
      '<svg $_svgAttrs><path d="M8 4v4H4M16 4v4h4M16 20v-4h4M8 20v-4H4"/></svg>';

  @override
  ScrcpySession createSession({ScrcpyOptions? options}) {
    _ensureRegistered();
    final id = 'device-${_nextId++}';
    final viewType = 'scrcpy-view-$id';

    final iframe = web.HTMLIFrameElement()
      ..src = 'scrcpy_frame.html?sessionId=$id'
      ..className = 'scrcpy-frame'
      ..setAttribute('allow', 'usb; clipboard-write; clipboard-read');

    _host.append(iframe);

    final session = ScrcpyWebSession(
      id: id,
      viewType: viewType,
      iframe: iframe,
      options: options ?? ScrcpyOptions.defaults,
    );
    _sessions[id] = session;
    // Gửi locale hiện tại xuống iframe mới tạo.
    session._postToFrame({'type': 'locale', 'locale': _locale});
    _ensureListening();
    markActive(session);
    return session;
  }

  @override
  void disposeSession(ScrcpySession session) {
    _sessions.remove(session.id);
    (session as ScrcpyWebSession).iframe.remove();
  }

  @override
  void applyLayout({required bool sideBySide}) {
    _host.className =
        'scrcpy-frame-host ${sideBySide ? 'layout-grid' : 'layout-tabs'}';
  }

  @override
  void markActive(ScrcpySession session) {
    for (final s in _sessions.values) {
      s.iframe.classList.toggle('active', identical(s, session));
    }
  }

  void _ensureListening() {
    if (_listening) return;
    _listening = true;

    web.window.addEventListener(
      'message',
      ((web.MessageEvent event) {
        _handleMessage(event);
      }).toJS,
    );
  }

  void _handleMessage(web.MessageEvent event) {
    // Chỉ chấp nhận message cùng origin.
    if (event.origin != web.window.location.origin) return;

    // Định tuyến: tìm phiên nào có contentWindow trùng nguồn message.
    final web.Window? source = event.source as web.Window?;
    ScrcpyWebSession? owner;
    for (final session in _sessions.values) {
      final window = session.iframe.contentWindow;
      if (window != null && source != null && source.equals(window).toDart) {
        owner = session;
        break;
      }
    }
    if (owner == null) return;

    final Object? data = event.data.dartify();
    if (data is! Map<Object?, Object?>) return;
    final type = data['type'] as String?;

    if (type == 'mutedState') {
      final muted = data['muted'] as bool? ?? false;
      onMuteStateChanged?.call(owner, muted);
      return;
    }

    if (type == 'screenshotResult') return;

    if (type != 'scrcpyState') return;

    final state = switch (data['state']) {
      'connecting' => ScrcpyState.connecting,
      'connected' => ScrcpyState.connected,
      'error' => ScrcpyState.error,
      'disconnected' => ScrcpyState.disconnected,
      _ => null,
    };
    if (state == null) return;

    owner.state.value = state;
    onStateChanged?.call(owner, state);
  }
}

ScrcpyService get scrcpyService => ScrcpyWebService.instance;

void bootstrapScrcpyService() {}
