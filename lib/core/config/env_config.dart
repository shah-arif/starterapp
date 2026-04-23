enum Environment {
  development,
  staging,
  production,
}

class EnvConfig {
  EnvConfig._();

  static const Environment _environment = Environment.production;

  static String get apiBaseUrl {
    switch (_environment) {
      case Environment.development:
        return 'https://test.neways3.com/api/application';
      case Environment.staging:
        return 'https://erp.neways3.com/api/application';
      case Environment.production:
        return 'https://erp.neways3.com/api/application';
    }
  }

  static String get appName {
    switch (_environment) {
      case Environment.development:
        return 'SuperHostel Dev';
      case Environment.staging:
        return 'SuperHostel Staging';
      case Environment.production:
        return 'SuperHostel';
    }
  }

  static bool get isProduction => _environment == Environment.production;
  static bool get isDevelopment => _environment == Environment.development;
  static bool get isStaging => _environment == Environment.staging;
}