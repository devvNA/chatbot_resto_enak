/// App-wide constants.
class AppConstants {
  AppConstants._();

  /// FastAPI backend base URL.
  ///
  /// Android emulator uses 10.0.2.2 to reach the host machine's localhost.
  /// For physical devices on the same Wi-Fi, replace with the machine's LAN IP.
  // static const String apiBaseUrl = 'http://10.0.2.2:8000';
  static const String apiBaseUrl = '10.225.245.53:8000';
}
