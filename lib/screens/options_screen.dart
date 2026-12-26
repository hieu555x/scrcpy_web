import 'package:flutter/material.dart';

import '../models/scrcpy_options.dart';
import '../theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';

/// Màn hình cài đặt kết nối — hiển thị full-page khi người dùng nhấn
/// "Kết nối thiết bị" từ màn hình chính.
class OptionsScreen extends StatefulWidget {
  final ScrcpyOptions options;
  final ValueChanged<ScrcpyOptions> onOptionsChanged;
  final VoidCallback onConnect;

  const OptionsScreen({
    super.key,
    required this.options,
    required this.onOptionsChanged,
    required this.onConnect,
  });

  @override
  State<OptionsScreen> createState() => _OptionsScreenState();
}

class _OptionsScreenState extends State<OptionsScreen>
    with TickerProviderStateMixin {
  late ScrcpyOptions _opts;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    _opts = widget.options;
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeOutCubic,
    );
    _fabController.forward();
  }

  @override
  void didUpdateWidget(covariant OptionsScreen old) {
    super.didUpdateWidget(old);
    if (widget.options != _opts) _opts = widget.options;
  }

  @override
  void dispose() {
    _fabController.dispose();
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

  String _formatBitRate(int bps) {
    if (bps >= 1_000_000) return '${(bps / 1_000_000).toStringAsFixed(1)} Mbps';
    if (bps >= 1_000) return '${(bps / 1_000).toStringAsFixed(0)} kbps';
    return '$bps bps';
  }

  int _parseBitRate(String s) {
    s = s.trim().toLowerCase();
    final m = RegExp(r'([\d.]+)\s*(mbps|kbps|bps)?').firstMatch(s);
    if (m == null) return 8_000_000;
    final num = double.tryParse(m.group(1) ?? '8') ?? 8.0;
    final unit = (m.group(2) ?? 'mbps').toLowerCase();
    if (unit.contains('mbps')) return (num * 1_000_000).round();
    if (unit.contains('kbps')) return (num * 1_000).round();
    return num.round();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final accent = isDark ? AppColors.accent : AppColors.accentDeep;
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ──────────────────────────────────────────
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                border: Border(
                  bottom: BorderSide(color: scheme.outlineVariant),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t!.connectOptionsTitle,
                          style: TextStyle(
                            fontFamily: AppFonts.display,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: scheme.onSurface,
                          ),
                        ),
                        Text(
                          t.connectOptionsSubtitle,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Reset button
                  IconButton(
                    onPressed: () {
                      setState(() => _opts = ScrcpyOptions.defaults);
                      widget.onOptionsChanged(ScrcpyOptions.defaults);
                    },
                    icon: Icon(
                      Icons.reset_tv_rounded,
                      size: 20,
                      color: scheme.onSurfaceVariant,
                    ),
                    tooltip: t.resetDefaultsTooltip,
                  ),
                ],
              ),
            ),

            // ── Content ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      if (_isCustomRes)
                        _OptionRow(
                          label: t.labelCustomSize,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _MiniInput(
                                value: _opts.customWidth.toString(),
                                onChanged: (v) => _update(
                                  'customWidth',
                                  int.tryParse(v) ?? 1080,
                                ),
                                width: 70,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '×',
                                style: TextStyle(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(width: 6),
                              _MiniInput(
                                value: _opts.customHeight.toString(),
                                onChanged: (v) => _update(
                                  'customHeight',
                                  int.tryParse(v) ?? 1920,
                                ),
                                width: 70,
                              ),
                            ],
                          ),
                        ),
                      _OptionRow(
                        label: t.labelVideoBitrate,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _MiniInput(
                              value: _formatBitRate(_opts.videoBitRate),
                              onChanged: (v) {
                                final bps = _parseBitRate(v);
                                if (bps != _opts.videoBitRate) {
                                  _update('videoBitRate', bps);
                                }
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
                            const SizedBox(width: 12),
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

                      const SizedBox(height: 16),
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
                            if (bps != _opts.audioBitRate) {
                              _update('audioBitRate', bps);
                            }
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

                      const SizedBox(height: 16),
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

                      const SizedBox(height: 16),
                      _SectionTitle(t.sectionCamera),
                      _OptionRow(
                        label: t.labelCameraMirror,
                        desc: t.descCameraMirror,
                        child: _Toggle(
                          value: _opts.cameraMirror,
                          onChanged: (v) => _update('cameraMirror', v),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom connect button ────────────────────────────
            FadeTransition(
              opacity: _fabAnimation,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  border: Border(top: BorderSide(color: scheme.outlineVariant)),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 520),
                  child: FilledButton.icon(
                    onPressed: widget.onConnect,
                    icon: const Icon(Icons.usb, size: 20),
                    label: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        t.connectDevice,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: scheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      minimumSize: const Size(double.infinity, 52),
                      textStyle: const TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.mono,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
          color: AppColors.accent,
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
    final accent = isDark ? AppColors.accent : AppColors.accentDeep;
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
            onPressed: () => onChanged(option.value),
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
    if (old.value != widget.value) _controller.text = widget.value;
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
            borderSide: BorderSide(color: AppColors.accent, width: 1.5),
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
