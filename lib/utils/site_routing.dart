import 'package:flutter/foundation.dart' show kIsWeb;

import '../i18n/locale_scope.dart' show AppLocale;
import '../widgets/site_app_bar.dart' show SiteSectionId;
import 'web_history_stub.dart'
    if (dart.library.js_interop) 'web_history_web.dart';

const _supportedLocales = {'en', 'ar', 'he'};

/// Parses an initial landing section from a URL path or fragment.
///
/// Supports:
/// - `/support`, `/support/`, `/he/support`, `/ar/support`, `/en/support`
/// - `/donate`, `/he/donate`, `/ar/donate`, `/en/donate`
/// - `/#support`, `/#donate`
SiteSectionId? parseInitialSectionFromUri(Uri uri) {
  final segs = uri.pathSegments
      .where((s) => s.trim().isNotEmpty)
      .map((s) => s.trim().toLowerCase())
      .toList();

  final String targetSeg;
  if (segs.isNotEmpty && _supportedLocales.contains(segs.first)) {
    targetSeg = segs.length > 1 ? segs[1] : '';
  } else {
    targetSeg = segs.isNotEmpty ? segs.first : '';
  }

  final fragment = uri.fragment.trim().toLowerCase();

  if (targetSeg == 'support' ||
      targetSeg == 'donate' ||
      fragment == 'support' ||
      fragment == 'donate') {
    return SiteSectionId.donate;
  }

  return null;
}

/// Returns the initial section requested by the browser URL on web, or `null`.
SiteSectionId? initialSectionFromWeb() {
  if (!kIsWeb) return null;
  return parseInitialSectionFromUri(Uri.base);
}

/// Updates the browser URL path on web to keep `/<locale>/support` in sync
/// with the active section while preserving query parameters.
void syncSectionPathWeb(AppLocale locale, SiteSectionId section) {
  if (!kIsWeb) return;
  final current = Uri.base;
  final path =
      section == SiteSectionId.donate ? '/$locale/support' : '/$locale';
  final newUri = Uri(
    path: path,
    queryParameters:
        current.queryParameters.isEmpty ? null : current.queryParameters,
  );
  replaceHistoryPath(newUri.toString());
}
