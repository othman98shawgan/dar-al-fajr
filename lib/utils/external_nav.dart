import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../content/site_content.dart';
import '../i18n/locale_scope.dart' show AppLocale;

/// Opens [rawUrl] in a new browser tab on web (`_blank`), or via the
/// external browser/application on native targets.
Future<void> openExternalUrl(
  BuildContext context,
  AppLocale locale,
  String rawUrl,
) async {
  final trimmed = rawUrl.trim();
  final uri = Uri.tryParse(trimmed);
  bool ok = false;
  if (trimmed.isNotEmpty && uri != null) {
    try {
      ok = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
    } catch (_) {
      ok = false;
    }
  }

  if (!ok && context.mounted) {
    final errMsg = t({
      'en': 'Could not open the link.',
      'ar': 'تعذّر فتح الرابط.',
      'he': 'לא ניתן לפתוח את הקישור.',
    }, locale);
    final copyLabel = t({
      'en': 'Copy Link',
      'ar': 'نسخ الرابط',
      'he': 'העתק קישור',
    }, locale);

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(errMsg),
          action: trimmed.isNotEmpty
              ? SnackBarAction(
                  label: copyLabel,
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: trimmed));
                  },
                )
              : null,
        ),
      );
  }
}
