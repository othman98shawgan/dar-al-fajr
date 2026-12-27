import 'package:web/web.dart' as web;

void replaceHistoryPath(String url) {
  web.window.history.replaceState(null, '', url);
}
