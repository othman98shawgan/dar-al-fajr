import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../content/site_content.dart';
import '../i18n/locale_scope.dart' show AppLocale;

/// Opens [rawUrl] in the same browser tab on web (`_self`), or via the
/// platform default handler on native targets.
Future<void> openSameTabUrl(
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
        mode: LaunchMode.platformDefault,
        webOnlyWindowName: '_self',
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
