import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:intl/intl.dart';

import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/utils/formatters.dart';

/// Reads text aloud with the operating system's voices (Windows SAPI /
/// macOS / Linux speech-dispatcher). For people who can't read: invoices,
/// totals and screen help can be spoken in the app language.
class SpeechService {
  static final FlutterTts _tts = FlutterTts();
  static bool _handlersSet = false;

  /// True while speaking; the read-aloud buttons listen to it.
  static final speaking = ValueNotifier<bool>(false);
  static bool get isSpeaking => speaking.value;

  /// BCP-47 voice tag for the app locale ("hi" -> "hi-IN").
  static String voiceTag(Locale locale) => switch (locale.languageCode) {
        'hi' => 'hi-IN',
        'gu' => 'gu-IN',
        'ne' => 'ne-NP',
        'en' => 'en-IN',
        final c => c,
      };

  /// Each plugin call is tried on its own: the Windows plugin has no isLanguageAvailable, and one unsupported
  /// call used to abort the whole read-aloud (nothing was spoken on Windows).
  static Future<T?> _try<T>(Future<T> Function() f) async {
    try {
      return await f();
    } catch (_) {
      return null;
    }
  }

  /// Picks an installed voice for [languageCode] (exact region first, e.g. hi-IN, then any hi-*). Returns false
  /// when this computer has no voice for that language.
  static Future<bool> _useVoiceFor(Locale locale) async {
    final voices = await _try(() => _tts.getVoices);
    if (voices is! List) return false;
    final tag = voiceTag(locale).toLowerCase();
    final lang = locale.languageCode.toLowerCase();
    Map<String, String>? pick;
    for (final v in voices) {
      if (v is! Map) continue;
      final name = v['name']?.toString() ?? '';
      final loc = (v['locale']?.toString() ?? '').toLowerCase().replaceAll('_', '-');
      if (loc == tag) {
        pick = {'name': name, 'locale': v['locale'].toString()};
        break;
      }
      if (pick == null && (loc == lang || loc.startsWith('$lang-'))) {
        pick = {'name': name, 'locale': v['locale'].toString()};
      }
    }
    if (pick == null) return false;
    await _try(() => _tts.setVoice(pick!));
    return true;
  }

  /// Whether this computer has a voice for [locale] (for choosing what to say).
  static Future<bool> hasVoiceFor(Locale locale) async {
    final voices = await _try(() => _tts.getVoices);
    if (voices is! List) return true; // can't tell: just try
    final lang = locale.languageCode.toLowerCase();
    return voices.any((v) {
      final loc = v is Map ? (v['locale']?.toString() ?? '').toLowerCase().replaceAll('_', '-') : '';
      return loc == lang || loc.startsWith('$lang-');
    });
  }

  /// Speaks [text] with a voice for [locale], else the system's default voice. Never throws: speech is a helper.
  static Future<void> speak(String text, Locale locale) async {
    if (!_handlersSet) {
      _handlersSet = true;
      _tts.setStartHandler(() => speaking.value = true);
      _tts.setCompletionHandler(() => speaking.value = false);
      _tts.setCancelHandler(() => speaking.value = false);
      _tts.setErrorHandler((_) => speaking.value = false);
    }
    await _try(() => _tts.stop());
    if (!await _useVoiceFor(locale)) await _useVoiceFor(const Locale('en'));
    await _try(() => _tts.setSpeechRate(0.45)); // a little slower than default: clearer
    speaking.value = true;
    final r = await _try(() => _tts.speak(text));
    if (r == null) speaking.value = false;
  }

  static Future<void> stop() async {
    speaking.value = false;
    await _try(() => _tts.stop());
  }

  /// The sentence read for an invoice: number, customer, total, status and
  /// due date — numbers written so voices read them naturally.
  static String invoiceSentence(AppLocalizations l10n, Invoice invoice,
      {required String numberText, required String localeName}) {
    final amount = AmountFormat.money(invoice.total).replaceAll(RegExp(r'\.00$'), '');
    final parts = <String>[
      l10n.speakInvoiceIntro(numberText.replaceFirst(RegExp(r'^\D*0*'), ''),
          invoice.customer.name.trim().isEmpty ? '—' : invoice.customer.name.trim()),
      l10n.speakInvoiceTotal(amount, _currencyWord(l10n, invoice.currencyCode)),
    ];
    final paid = invoice.payments.fold<double>(0, (s, p) => s + p.amountPaid);
    final due = invoice.total - paid;
    if (paid > 0.005 && due > 0.005) {
      parts.add(l10n.speakInvoicePartlyPaid(
          AmountFormat.money(due).replaceAll(RegExp(r'\.00$'), '')));
    } else if (due <= 0.005) {
      parts.add(l10n.speakInvoicePaid);
    }
    if (invoice.dueDate != null && due > 0.005) {
      parts.add(l10n.speakInvoiceDue(_monthDay(invoice.dueDate!, localeName)));
    }
    return parts.join(' ');
  }

  /// 'September 20' in the app language; English if that locale's date
  /// data isn't loaded (speech must never fail).
  static String _monthDay(DateTime d, String localeName) {
    try {
      return DateFormat.MMMMd(localeName).format(d);
    } catch (_) {
      return DateFormat.MMMMd('en_US').format(d);
    }
  }

  static String _currencyWord(AppLocalizations l10n, String code) =>
      code == 'INR' ? l10n.speakRupees : code;
}

/// Speaker button: reads [text] aloud; tap again to stop.
class ReadAloudButton extends StatefulWidget {
  final String Function() text;
  final double size;
  const ReadAloudButton({super.key, required this.text, this.size = 20});

  @override
  State<ReadAloudButton> createState() => _ReadAloudButtonState();
}

class _ReadAloudButtonState extends State<ReadAloudButton> {
  bool _mine = false; // this button started the current speech

  @override
  void initState() {
    super.initState();
    SpeechService.speaking.addListener(_changed);
  }

  void _changed() {
    if (!SpeechService.speaking.value && _mine && mounted) setState(() => _mine = false);
  }

  @override
  void dispose() {
    SpeechService.speaking.removeListener(_changed);
    if (_mine && SpeechService.isSpeaking) SpeechService.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final on = _mine && SpeechService.isSpeaking;
    return IconButton(
      tooltip: on ? l10n.speakStop : l10n.speakReadAloud,
      icon: Icon(on ? Icons.stop_circle_outlined : Icons.volume_up_outlined, size: widget.size),
      onPressed: () async {
        if (on) {
          await SpeechService.stop();
          if (mounted) setState(() => _mine = false);
          return;
        }
        setState(() => _mine = true);
        await SpeechService.speak(widget.text(), Localizations.localeOf(context));
        if (mounted) setState(() {});
      },
    );
  }
}
