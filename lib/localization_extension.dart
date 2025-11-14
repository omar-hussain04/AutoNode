import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
extension LocalizationExtension on BuildContext {
  /// Get translation for a key
  @NowaGenerated()
  String tr(String key) {
    return AppState.of(this, listen: false).translate(key);
  }

  /// Get AppState for translations (with listen option)
  @NowaGenerated()
  AppState get appState {
    return AppState.of(this);
  }
}
