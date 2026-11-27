/// SAFORA Application Configuration
///
/// Centralized configuration constants for the SAFORA app.

/// Application metadata
class AppConfig {
  // Private constructor
  AppConfig._();

  // =========================================================================
  // APP INFO
  // =========================================================================

  static const String appName = 'SAFORA';
  static const String appDescription = 'Offline-first AI disaster preparedness & emergency response';
  static const String version = '1.0.0';
  static const String buildNumber = '1';

  // =========================================================================
  // API CONFIGURATION
  // =========================================================================

  /// Base URL for the Axum backend API
  /// Use 10.0.2.2 for Android emulator to reach host localhost
  /// Use actual LAN IP for physical device testing
  static const String apiBaseUrl = 'http://10.0.2.2:3000/api/v1';

  /// API timeout in seconds
  static const int apiTimeoutSeconds = 30;

  /// Maximum retry attempts for API calls
  static const int maxRetryAttempts = 3;

  // =========================================================================
  // STORAGE CONFIGURATION
  // =========================================================================

  /// Database name
  static const String databaseName = 'safora.db';

  /// Database version
  static const int databaseVersion = 1;

  /// Shared preferences keys
  static const String prefsFirstLaunch = 'first_launch';
  static const String prefsLanguage = 'language_code';
  static const String prefsRegion = 'region_code';
  static const String prefsThemeMode = 'theme_mode';
  static const String prefsLocationEnabled = 'location_enabled';
  static const String prefsNotificationsEnabled = 'notifications_enabled';
  static const String prefsBackgroundSyncEnabled = 'background_sync_enabled';
  static const String prefsLastSyncAt = 'last_sync_at';
  static const String prefsEmergencyContacts = 'emergency_contacts';
  static const String prefsSosAutoSend = 'sos_auto_send';
  static const String prefsUnitsMetric = 'units_metric';

  // =========================================================================
  // OFFLINE CONTENT CONFIGURATION
  // =========================================================================

  /// Maximum guide content size for offline storage (MB)
  static const int maxOfflineContentMB = 100;

  /// Guide content expiration days (0 = never expire)
  static const int guideExpirationDays = 0;

  /// Minimum free storage required for downloads (MB)
  static const int minFreeStorageMB = 500;

  // =========================================================================
  // SYNC CONFIGURATION
  // =========================================================================

  /// Sync interval in minutes (when online)
  static const int syncIntervalMinutes = 30;

  /// Maximum items per sync batch
  static const int syncBatchSize = 50;

  /// Sync retry delay base (seconds)
  static const int syncRetryDelayBaseSeconds = 60;

  /// Maximum sync retry delay (seconds)
  static const int syncRetryDelayMaxSeconds = 3600;

  // =========================================================================
  // LOCATION CONFIGURATION
  // =========================================================================

  /// Location update interval (seconds)
  static const int locationUpdateIntervalSeconds = 30;

  /// Location accuracy threshold (meters)
  static const double locationAccuracyThreshold = 50.0;

  /// Geofence radius for alerts (meters)
  static const double geofenceRadiusMeters = 5000.0;

  // =========================================================================
  // NOTIFICATION CONFIGURATION
  // =========================================================================

  /// Notification channel IDs
  static const String channelEmergency = 'emergency_alerts';
  static const String channelWeather = 'weather_alerts';
  static const String channelSync = 'sync_status';
  static const String channelGeneral = 'general';

  // =========================================================================
  // SOS CONFIGURATION
  // =========================================================================

  /// SOS message template
  static const String sosMessageTemplate =
      'EMERGENCY: I need help. My location: {location}. Time: {time}. Message: {message}';

  /// Maximum SOS message length
  static const int sosMaxMessageLength = 160;

  /// SOS retry interval (seconds)
  static const int sosRetryIntervalSeconds = 60;

  /// Maximum SOS retry attempts
  static const int sosMaxRetryAttempts = 10;

  // =========================================================================
  // AI/AGENT CONFIGURATION
  // =========================================================================

  /// Maximum conversation history length
  static const int maxConversationHistory = 20;

  /// Agent response timeout (seconds)
  static const int agentResponseTimeoutSeconds = 30;

  /// Enable local model inference (if available)
  static const bool enableLocalModel = true;

  /// Fallback to retrieval-only mode if model unavailable
  static const bool enableRetrievalFallback = true;

  // =========================================================================
  // UI CONFIGURATION
  // =========================================================================

  /// Default animation duration (milliseconds)
  static const int defaultAnimationMs = 200;

  /// Page transition duration (milliseconds)
  static const int pageTransitionMs = 300;

  /// Bottom nav bar height
  static const double bottomNavHeight = 64.0;

  /// App bar height
  static const double appBarHeight = 56.0;

  /// Default padding
  static const double defaultPadding = 16.0;

  /// Default border radius
  static const double defaultBorderRadius = 12.0;

  /// Card elevation
  static const double cardElevation = 1.0;

  // =========================================================================
  // EMERGENCY NUMBERS (DEFAULT - OVERRIDDEN BY REGION)
  // =========================================================================

  /// Default emergency number (US/Canada)
  static const String defaultEmergencyNumber = '911';

  /// Default emergency services
  static const Map<String, String> defaultEmergencyServices = {
    'police': '911',
    'fire': '911',
    'medical': '911',
    'coastguard': '911',
    'mountain_rescue': '911',
  };

  // =========================================================================
  // REGION DEFAULTS
  // =========================================================================

  /// Default region code
  static const String defaultRegionCode = 'US';

  /// Default language code
  static const String defaultLanguageCode = 'en';

  /// Supported language codes
  static const List<String> supportedLanguages = [
    'en', // English
    'es', // Spanish
    'fr', // French
    'hi', // Hindi
    'bn', // Bengali
    'zh', // Chinese (Simplified)
    'ar', // Arabic
    'pt', // Portuguese
    'ru', // Russian
    'ja', // Japanese
  ];

  // =========================================================================
  // DEBUG/DEVELOPMENT
  // =========================================================================

  /// Enable debug logging
  static const bool debugLogging = true;

  /// Show debug banner in debug mode
  static const bool showDebugBanner = true;

  /// Mock API responses for development
  static const bool useMockApi = false;

  /// Simulate network delay (ms)
  static const int mockNetworkDelayMs = 500;

  /// Simulate offline mode
  static const bool simulateOffline = false;
}

/// Theme mode enumeration
enum AppThemeMode {
  system,
  light,
  dark,
}

/// Region configuration
class RegionConfig {
  final String code;
  final String name;
  final String languageCode;
  final String emergencyNumber;
  final Map<String, String> emergencyServices;
  final bool metricUnits;
  final String timeZone;
  final List<String> hazardTypes;

  const RegionConfig({
    required this.code,
    required this.name,
    required this.languageCode,
    required this.emergencyNumber,
    required this.emergencyServices,
    required this.metricUnits,
    required this.timeZone,
    required this.hazardTypes,
  });

  /// Default US region
  static const RegionConfig us = RegionConfig(
    code: 'US',
    name: 'United States',
    languageCode: 'en',
    emergencyNumber: '911',
    emergencyServices: {
      'police': '911',
      'fire': '911',
      'medical': '911',
      'coastguard': '911',
      'mountain_rescue': '911',
    },
    metricUnits: false,
    timeZone: 'America/New_York',
    hazardTypes: ['flood', 'earthquake', 'fire', 'storm', 'heat', 'cold', 'tornado', 'hurricane'],
  );

  /// India region
  static const RegionConfig india = RegionConfig(
    code: 'IN',
    name: 'India',
    languageCode: 'en',
    emergencyNumber: '112',
    emergencyServices: {
      'police': '100',
      'fire': '101',
      'medical': '108',
      'coastguard': '112',
      'mountain_rescue': '112',
    },
    metricUnits: true,
    timeZone: 'Asia/Kolkata',
    hazardTypes: ['flood', 'earthquake', 'fire', 'storm', 'heat', 'cyclone', 'landslide', 'tsunami'],
  );

  /// Bangladesh region
  static const RegionConfig bangladesh = RegionConfig(
    code: 'BD',
    name: 'Bangladesh',
    languageCode: 'bn',
    emergencyNumber: '999',
    emergencyServices: {
      'police': '999',
      'fire': '999',
      'medical': '999',
      'coastguard': '999',
      'mountain_rescue': '999',
    },
    metricUnits: true,
    timeZone: 'Asia/Dhaka',
    hazardTypes: ['flood', 'cyclone', 'storm', 'heat', 'landslide', 'earthquake'],
  );

  /// Get region by code
  static RegionConfig? getByCode(String code) {
    switch (code.toUpperCase()) {
      case 'US':
        return us;
      case 'IN':
        return india;
      case 'BD':
        return bangladesh;
      default:
        return us; // Default to US
    }
  }

  /// All supported regions
  static const List<RegionConfig> all = [us, india, bangladesh];
}