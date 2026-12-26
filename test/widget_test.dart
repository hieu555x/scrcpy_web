import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrcpy_web/main.dart';
import 'package:scrcpy_web/services/scrcpy_service_stub.dart'
    if (dart.library.js_interop) 'package:scrcpy_web/services/scrcpy_web_service.dart';
import 'package:scrcpy_web/services/settings_service_stub.dart';
import 'package:scrcpy_web/viewmodels/theme_controller.dart';
import 'package:scrcpy_web/widgets/deck_widgets.dart';
import 'package:scrcpy_web/widgets/scrcpy_web_widget.dart';

void main() {
  testWidgets('Smoke test: build ScrcpyWebWidget', (WidgetTester tester) async {
    final localeController = LocaleController(settings: SettingsServiceStub());
    final themeController = ThemeController(settings: SettingsServiceStub());

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: supportedLocales,
        locale: const Locale('en'),
        home: ScrcpyWebApp(
          themeController: themeController,
          localeController: localeController,
        ),
      ),
    );
    // Co效 ứng FadeIn chạy xong.
    await tester.pumpAndSettle();

    expect(find.textContaining('Scrcpy Web'), findsOneWidget);
    expect(find.byType(LocaleToggle), findsOneWidget);
    expect(find.byType(ScrcpyWebWidget), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);
  });

  testWidgets(
    'SignalDot bật/tắt pulse nhiều lần không tạo ticker trùng (hồi quy)',
    (WidgetTester tester) async {
      // Kịch bản thật: connecting → connected → connecting... SignalDot
      // phải hủy controller cũ và tạo controller mới an toàn.
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: SignalDot(color: Colors.red)),
          ),
        ),
      );
      await tester.pump();

      for (var i = 0; i < 3; i++) {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: SignalDot(color: Colors.red, pulse: true)),
            ),
          ),
        );
        await tester.pump();
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: SignalDot(color: Colors.red)),
            ),
          ),
        );
        await tester.pump();
      }

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: SignalDot(color: Colors.red, pulse: true)),
          ),
        ),
      );
      // Pulse lặp vô hạn nên không dùng pumpAndSettle - chỉ cần vài frame
      // để chắc chắn controller mới chạy không văng exception.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
    },
  );

  // Chế độ phóng to chỉ tồn tại trên web (kIsWeb): chạy test này bằng
  // `flutter test --platform chrome`. Nút zoom là phần tử DOM nằm trong
  // platform view host (nổi trên iframe) — hit-test DOM thật không chạy
  // trong widget test nên mô phỏng click qua callback của service.
  if (kIsWeb) {
    testWidgets('Chế độ phóng to ẩn/hiện thanh trên và dock điều khiển', (
      WidgetTester tester,
    ) async {
      final localeController = LocaleController(
        settings: SettingsServiceStub(),
      );
      final themeController = ThemeController(settings: SettingsServiceStub());

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: supportedLocales,
          locale: const Locale('en'),
          home: ScrcpyWebApp(
            themeController: themeController,
            localeController: localeController,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Kết nối một chạm: trực tiếp tạo thiết bị trên stage.
      await tester.tap(find.byType(ConnectButton));
      await tester.pumpAndSettle();

      // Bật phóng to: ẩn thanh trên + dock, stage chiếm phần còn lại.
      scrcpyService.onZoomToggled!();
      await tester.pumpAndSettle();
      expect(find.byType(ConnectButton), findsNothing);
      expect(find.textContaining('Esc = Back'), findsNothing);

      // Tắt: khôi phục đầy đủ chrome.
      scrcpyService.onZoomToggled!();
      await tester.pumpAndSettle();
      expect(find.byType(ConnectButton), findsOneWidget);
      expect(find.textContaining('Esc = Back'), findsOneWidget);
    });
  }
}
