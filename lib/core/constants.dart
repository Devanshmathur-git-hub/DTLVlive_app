class AppConstants {
  // ── Backend ─────────────────────────────────────────────────────────────
  // Android emulator → host machine: use 10.0.2.2
  // Real device on same Wi-Fi: use your machine's local IP, e.g. 192.168.x.x
  static const String baseUrl = 'http://192.168.1.36:3000/api';

  // ── Auth Mode ────────────────────────────────────────────────────────────
  // The original DTLV website bundle you provided uses demo-only auth:
  // any email/password works and a local user is persisted.
  //
  // Set to false only when you have a real backend ready at `baseUrl`.
  static const bool demoAuth = true;

  // ── Secure Storage Keys ──────────────────────────────────────────────────
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String listingsKey = 'listings_data';

  // ── Timeouts (ms) ────────────────────────────────────────────────────────
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // ── App ──────────────────────────────────────────────────────────────────
  static const String appName = 'LiveDTLV';
}
