import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/palette.dart';
import '../../../core/theme/surfaces.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/settings/app_preferences.dart';
import '../../../services/app_telemetry.dart';
import '../../../services/audio_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _music = GameAudio.instance.musicEnabled;
  bool _effects = GameAudio.instance.effectsEnabled;
  bool _reducedMotion = false;
  bool _telemetryConsent = false;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final telemetryConsent = await AppTelemetry.instance.loadConsent();
    if (mounted)
      setState(() {
        _reducedMotion = prefs.getBool('reducedMotion') ?? false;
        _telemetryConsent = telemetryConsent;
      });
  }

  Widget _panel({required Widget child}) => Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Surfaces.panel(context),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Palette.violet.withAlpha(41)),
    ),
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final selectedLocale = AppPreferences.instance.locale.scriptCode == 'Hant'
        ? 'zh_Hant'
        : AppPreferences.instance.locale.languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(t.settings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Palette.violet, Palette.navy],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🎮  OKIVA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  t.settings,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(Icons.palette_rounded, t.theme),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final mode in ThemeMode.values)
                      ChoiceChip(
                        label: Text(switch (mode) {
                          ThemeMode.system => t.system,
                          ThemeMode.light => t.light,
                          ThemeMode.dark => t.dark,
                        }),
                        selected: AppPreferences.instance.themeMode == mode,
                        onSelected: (_) async {
                          await AppPreferences.instance.setTheme(mode);
                          if (mounted) setState(() {});
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
          _panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(Icons.language_rounded, t.language),
                const SizedBox(height: 8),
                DropdownButton<String>(
                  isExpanded: true,
                  value: selectedLocale,
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                    DropdownMenuItem(value: 'en', child: Text('English')),
                    DropdownMenuItem(value: 'de', child: Text('Deutsch')),
                    DropdownMenuItem(value: 'fr', child: Text('Français')),
                    DropdownMenuItem(value: 'es', child: Text('Español')),
                    DropdownMenuItem(value: 'pt', child: Text('Português')),
                    DropdownMenuItem(value: 'it', child: Text('Italiano')),
                    DropdownMenuItem(value: 'nl', child: Text('Nederlands')),
                    DropdownMenuItem(value: 'pl', child: Text('Polski')),
                    DropdownMenuItem(value: 'ru', child: Text('Русский')),
                    DropdownMenuItem(value: 'ar', child: Text('العربية')),
                    DropdownMenuItem(value: 'ja', child: Text('日本語')),
                    DropdownMenuItem(value: 'ko', child: Text('한국어')),
                    DropdownMenuItem(value: 'zh', child: Text('简体中文')),
                    DropdownMenuItem(value: 'hi', child: Text('हिन्दी')),
                    DropdownMenuItem(value: 'th', child: Text('ไทย')),
                    DropdownMenuItem(value: 'vi', child: Text('Tiếng Việt')),
                    DropdownMenuItem(
                      value: 'id',
                      child: Text('Bahasa Indonesia'),
                    ),
                    DropdownMenuItem(value: 'ms', child: Text('Bahasa Melayu')),
                    DropdownMenuItem(value: 'zh_Hant', child: Text('繁體中文')),
                    DropdownMenuItem(value: 'bn', child: Text('বাংলা')),
                    DropdownMenuItem(value: 'ur', child: Text('اردو')),
                    DropdownMenuItem(value: 'mr', child: Text('मराठी')),
                    DropdownMenuItem(value: 'te', child: Text('తెలుగు')),
                    DropdownMenuItem(value: 'ta', child: Text('தமிழ்')),
                    DropdownMenuItem(value: 'fa', child: Text('فارسی (Beta)')),
                    DropdownMenuItem(
                      value: 'sw',
                      child: Text('Kiswahili (Beta)'),
                    ),
                    DropdownMenuItem(
                      value: 'uk',
                      child: Text('Українська (Beta)'),
                    ),
                    DropdownMenuItem(
                      value: 'fil',
                      child: Text('Filipino (Beta)'),
                    ),
                    DropdownMenuItem(value: 'ro', child: Text('Română (Beta)')),
                  ],
                  onChanged: (language) async {
                    if (language == null) return;
                    await AppPreferences.instance.setLanguage(language);
                    if (mounted) setState(() {});
                  },
                ),
              ],
            ),
          ),
          _panel(
            child: Column(
              children: [
                _toggle(
                  Icons.music_note_rounded,
                  t.music,
                  t.musicDetail,
                  _music,
                  () async {
                    await GameAudio.instance.toggleMusic();
                    if (mounted)
                      setState(() => _music = GameAudio.instance.musicEnabled);
                  },
                ),
                const Divider(height: 24),
                _toggle(
                  Icons.volume_up_rounded,
                  t.effects,
                  t.effectsDetail,
                  _effects,
                  () async {
                    await GameAudio.instance.toggleEffects();
                    if (mounted)
                      setState(
                        () => _effects = GameAudio.instance.effectsEnabled,
                      );
                  },
                ),
                const Divider(height: 24),
                _toggle(
                  Icons.animation_rounded,
                  t.motion,
                  t.motionDetail,
                  _reducedMotion,
                  () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('reducedMotion', !_reducedMotion);
                    if (mounted)
                      setState(() => _reducedMotion = !_reducedMotion);
                  },
                ),
              ],
            ),
          ),
          _panel(
            child: Material(
              color: Colors.transparent,
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.analyticsConsentTitle),
                subtitle: Text(t.analyticsConsentDetail),
                value: _telemetryConsent,
                onChanged: (consent) async {
                  await AppTelemetry.instance.setConsent(consent);
                  if (mounted) setState(() => _telemetryConsent = consent);
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              t.storageNotice,
              style: TextStyle(color: Surfaces.muted(context), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _title(IconData icon, String title) => Row(
    children: [
      Icon(icon, color: Palette.violet),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: Surfaces.ink(context),
          ),
        ),
      ),
    ],
  );

  Widget _toggle(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    VoidCallback onTap,
  ) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Palette.lilac,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: Palette.violet),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Surfaces.ink(context),
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Surfaces.muted(context)),
              ),
            ],
          ),
        ),
        Switch(value: value, onChanged: (_) => onTap()),
      ],
    ),
  );
}
