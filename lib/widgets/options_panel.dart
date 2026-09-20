import 'package:flutter/material.dart';

import '../models/scrcpy_options.dart';
import '../theme/app_theme.dart';
import '../viewmodels/locale_controller.dart';
import '../l10n/generated/app_localizations.dart';

/// Panel tùy chọn kết nối hiển thị inline trên giao diện Flutter.
///
/// Hiển thị khi chưa có thiết bị nào kết nối (dưới empty state),
/// và có thể mở/thu nhỏ thành sidebar khi đã có thiết bị.
class OptionsPanel extends StatefulWidget {
  final ScrcpyOptions options;
  final ValueChanged<ScrcpyOptions> onOptionsChanged;
  final VoidCallback onConnect;
  final bool expanded;
  final LocaleController? localeController;

  const OptionsPanel({
    super.key,
    required this.options,
    required this.onOptionsChanged,
    required this.onConnect,
    this.expanded = false,
    this.localeController,
  });

  @override
  State<OptionsPanel> createState() => _OptionsPanelState();
}

class _OptionsPanelState extends State<OptionsPanel>
    with TickerProviderStateMixin {
  late ScrcpyOptions _opts;
  late AnimationController _expandController;

  @override
  void initState() {
    super.initState();
    _opts = widget.options;
    _expandController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    if (widget.expanded) {
      _expandController.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant OptionsPanel old) {
    super.didUpdateWidget(old);
    if (widget.options != _opts) {
      _opts = widget.options;
    }
    if (widget.expanded != old.expanded) {
      if (widget.expanded) {
        _expandController.forward();
      } else {
        _expandController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _expandController.dispose();
    super.dispose();
  }

  void _update(String fn, dynamic value) {
    final updated = _callFn(fn, value);
    if (updated != _opts) {
      setState(() => _opts = updated);
      widget.onOptionsChanged(updated);
    }
  }

  ScrcpyOptions _callFn(String fn, dynamic value) {
    switch (fn) {
      case 'video':
        return _opts.copyWith(video: value as bool);
      case 'resolution':
        return _opts.copyWith(resolution: value as String);
      case 'customWidth':
        return _opts.copyWith(customWidth: value as int);
      case 'customHeight':
        return _opts.copyWith(customHeight: value as int);
      case 'videoBitRate':
        return _opts.copyWith(videoBitRate: value as int);
      case 'maxFps':
        return _opts.copyWith(maxFps: value as int);
      case 'videoCodec':
        return _opts.copyWith(videoCodec: value as String);
      case 'audio':
        return _opts.copyWith(audio: value as bool);
      case 'audioCodec':
        return _opts.copyWith(audioCodec: value as String);
      case 'audioBitRate':
        return _opts.copyWith(audioBitRate: value as int);
      case 'audioSource':
        return _opts.copyWith(audioSource: value as String);
      case 'control':
        return _opts.copyWith(control: value as bool);
      case 'sendFrameMeta':
        return _opts.copyWith(sendFrameMeta: value as bool);
      case 'clipboardAutosync':
        return _opts.copyWith(clipboardAutosync: value as bool);
      case 'stayAwake':
        return _opts.copyWith(stayAwake: value as bool);
      case 'cameraMirror':
        return _opts.copyWith(cameraMirror: value as bool);
      case 'angle':
        return _opts.copyWith(angle: value as int);
      case 'showTouches':
        return _opts.copyWith(showTouches: value as bool);
      default:
        return _opts;
    }
  }

  bool get _isCustomRes => _opts.resolution == 'custom';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.mint : AppColors.mintDeep;
    final scheme = Theme.of(context).colorScheme;
    final t = AppLocalizations.of(context);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: accent.withAlpha(20),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: accent.withAlpha(70)),
              ),
              alignment: Alignment.center,
              child: Icon(Icons.tune, size: 18, color: accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t!.connectOptionsTitle,
                    style: TextStyle(
                      fontFamily: AppFonts.display,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
                  ),
                  Text(
                    t.connectOptionsPanelSubtitle,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _update('expand', !widget.expanded),
              icon: Icon(
                widget.expanded ? Icons.close_rounded : Icons.tune_rounded,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Video section
        _SectionTitle(t.sectionVideo),
        _OptionRow(
          label: t.labelVideoEnable,
          desc: t.descVideoEnable,
          child: _Toggle(
            value: _opts.video,
            onChanged: (v) => _update('video', v),
          ),
        ),
        _OptionRow(
          label: t.labelResolution,
          child: _PillSelect(
            value: _opts.resolution,
            options: [
              _PillOption('default', t.resolutionDefault),
              _PillOption('original', t.resolutionOriginal),
              _PillOption('custom', t.resolutionCustom),
            ],
            onChanged: (v) => _update('resolution', v),
          ),
        ),
        if (_isCustomRes) ...[
          _OptionRow(
            label: t.labelCustomSize,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MiniInput(
                  value: _opts.customWidth.toString(),
                  onChanged: (v) =>
                      _update('customWidth', int.tryParse(v) ?? 1080),
                  width: 70,
                ),
                const SizedBox(width: 6),
                Text('×', style: TextStyle(color: scheme.onSurfaceVariant)),
                const SizedBox(width: 6),
                _MiniInput(
                  value: _opts.customHeight.toString(),
                  onChanged: (v) =>
                      _update('customHeight', int.tryParse(v) ?? 1920),
                  width: 70,
                ),
              ],
            ),
          ),
        ],
        _OptionRow(
          label: t.labelVideoBitrate,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MiniInput(
                value: _formatBitRate(_opts.videoBitRate),
                onChanged: (v) {
                  final bps = _parseBitRate(v);
                  if (bps != _opts.videoBitRate) _update('videoBitRate', bps);
                },
                width: 80,
              ),
              const SizedBox(width: 8),
              _PillSelect(
                value: _opts.videoCodec,
                options: const [
                  _PillOption('h264', 'H.264'),
                  _PillOption('h265', 'H.265'),
                  _PillOption('av1', 'AV1'),
                ],
                onChanged: (v) => _update('videoCodec', v),
              ),
            ],
          ),
        ),
        _OptionRow(
          label: t.labelMaxFps,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Slider(
                  value: _opts.maxFps.toDouble(),
                  min: 0,
                  max: 120,
                  divisions: 12,
                  label: _opts.maxFps == 0
                      ? t.unlimited
                      : '${_opts.maxFps} fps',
                  activeColor: accent,
                  onChanged: (v) => _update('maxFps', v.round()),
                ),
              ),
              Text(
                _opts.maxFps == 0 ? '∞' : '${_opts.maxFps}',
                style: TextStyle(
                  fontFamily: AppFonts.mono,
                  fontSize: 11,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Audio section
        _SectionTitle(t.sectionAudio),
        _OptionRow(
          label: t.labelAudioEnable,
          desc: t.descAudioEnable,
          child: _Toggle(
            value: _opts.audio,
            onChanged: (v) => _update('audio', v),
          ),
        ),
        _OptionRow(
          label: t.labelAudioCodec,
          child: _PillSelect(
            value: _opts.audioCodec,
            options: const [
              _PillOption('opus', 'Opus'),
              _PillOption('aac', 'AAC'),
              _PillOption('raw', 'Raw'),
            ],
            onChanged: (v) => _update('audioCodec', v),
          ),
        ),
        _OptionRow(
          label: t.labelAudioBitrate,
          child: _MiniInput(
            value: _formatBitRate(_opts.audioBitRate),
            onChanged: (v) {
              final bps = _parseBitRate(v);
              if (bps != _opts.audioBitRate) _update('audioBitRate', bps);
            },
            width: 80,
          ),
        ),
        _OptionRow(
          label: t.labelAudioSource,
          child: _PillSelect(
            value: _opts.audioSource,
            options: [
              _PillOption('output', t.audioSourceSpeaker),
              _PillOption('playback', t.audioSourcePlayback),
              _PillOption('mic-unprocessed', t.audioSourceMic),
              _PillOption(
                'mic-camcorder',
                t.audioSourceMicCamcorder,
              ),
            ],
            onChanged: (v) => _update('audioSource', v),
          ),
        ),

        const SizedBox(height: 8),

        // Screen section
        _SectionTitle(t.sectionScreen),
        _OptionRow(
          label: t.labelControl,
          desc: t.descControl,
          child: _Toggle(
            value: _opts.control,
            onChanged: (v) => _update('control', v),
          ),
        ),
        _OptionRow(
          label: t.labelClipboard,
          desc: t.descClipboard,
          child: _Toggle(
            value: _opts.clipboardAutosync,
            onChanged: (v) => _update('clipboardAutosync', v),
          ),
        ),
        _OptionRow(
          label: t.labelStayAwake,
          desc: t.descStayAwake,
          child: _Toggle(
            value: _opts.stayAwake,
            onChanged: (v) => _update('stayAwake', v),
          ),
        ),
        _OptionRow(
          label: t.labelShowTouches,
          desc: t.descShowTouches,
          child: _Toggle(
            value: _opts.showTouches,
            onChanged: (v) => _update('showTouches', v),
          ),
        ),
        _OptionRow(
          label: t.labelRotation,
          child: _PillSelect(
            value: _opts.angle.toString(),
            options: const [
              _PillOption('0', '0°'),
              _PillOption('90', '90°'),
              _PillOption('180', '180°'),
              _PillOption('270', '270°'),
            ],
            onChanged: (v) => _update('angle', int.parse(v)),
          ),
        ),

        const SizedBox(height: 8),

        // Camera section
        _SectionTitle(t.sectionCamera),
        _OptionRow(
          label: t.labelCameraMirror,
          desc: t.descCameraMirror,
          child: _Toggle(
            value: _opts.cameraMirror,
            onChanged: (v) => _update('cameraMirror', v),
          ),
        ),

        const SizedBox(height: 16),

        // Connect button
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: widget.onConnect,
            icon: const Icon(Icons.usb, size: 18),
            label: Text(t.connectDevice),
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: scheme.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 14),
              textStyle: const TextStyle(
                fontFamily: AppFonts.body,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      constraints: BoxConstraints(
        maxWidth: widget.expanded ? 480 : double.infinity,
      ),
      child: FadeIn(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: content,
        ),
      ),
    );
  }

  String _formatBitRate(int bps) {
    if (bps >= 1_000_000) return '${(bps / 1_000_000).toStringAsFixed(1)} Mbps';
    if (bps >= 1_000) return '${(bps / 1_000).toStringAsFixed(0)} kbps';
    return '$bps bps';
  }

  int _parseBitRate(String s) {
    s = s.trim().toLowerCase();
    final m = RegExp(
      r'([\d.]+)\s*(mbps|kbps|bps)?',
    ).firstMatch(s.trim().toLowerCase());
    if (m == null) return 8_000_000;
    final num = double.tryParse(m.group(1) ?? '8') ?? 8.0;
    final unit = (m.group(2) ?? 'mbps').toLowerCase();
    if (unit.contains('mbps')) return (num * 1_000_000).round();
    if (unit.contains('kbps')) return (num * 1_000).round();
    return num.round();
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.mono,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
          color: AppColors.mint,
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  final String label;
  final String? desc;
  final Widget child;

  const _OptionRow({this.desc, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: desc == null
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: scheme.onSurface,
                  ),
                ),
                if (desc != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      desc!,
                      style: TextStyle(
                        fontSize: 11,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          child,
        ],
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _Toggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.mint : AppColors.mintDeep;
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 40,
        height: 22,
        decoration: BoxDecoration(
          color: value
              ? accent.withAlpha(30)
              : Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: value
                ? accent.withAlpha(100)
                : Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        child: Align(
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(right: 3, left: 3),
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: value
                    ? accent
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PillSelect extends StatelessWidget {
  final String value;
  final List<_PillOption> options;
  final ValueChanged<String> onChanged;

  const _PillSelect({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final selected = options.firstWhere(
      (o) => o.value == value,
      orElse: () => options.first,
    );
    return MenuAnchor(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: controller.isOpen ? controller.close : controller.open,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selected.label,
                  style: TextStyle(fontSize: 12, color: scheme.onSurface),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.expand_more_rounded,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        );
      },
      menuChildren: [
        for (final option in options)
          MenuItemButton(
            onPressed: () {
              onChanged(option.value);
            },
            child: Text(option.label),
          ),
      ],
    );
  }
}

class _PillOption {
  final String value;
  final String label;
  const _PillOption(this.value, this.label);
}

class _MiniInput extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final double width;

  const _MiniInput({
    required this.value,
    required this.onChanged,
    this.width = 80,
  });

  @override
  State<_MiniInput> createState() => _MiniInputState();
}

class _MiniInputState extends State<_MiniInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant _MiniInput old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: widget.width),
      child: TextField(
        controller: _controller,
        style: TextStyle(
          fontFamily: AppFonts.mono,
          fontSize: 12,
          color: scheme.onSurface,
        ),
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 5,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(color: scheme.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(color: scheme.outlineVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(color: AppColors.mint, width: 1.5),
          ),
          isDense: true,
          filled: true,
          fillColor: scheme.surfaceContainerLow,
        ),
        onChanged: widget.onChanged,
        onSubmitted: widget.onChanged,
      ),
    );
  }
}

class FadeIn extends StatefulWidget {
  final Widget child;

  const FadeIn({super.key, required this.child});

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      child: widget.child,
    );
  }
}
