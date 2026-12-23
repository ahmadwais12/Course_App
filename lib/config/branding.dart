/// Pouyan Education branding — matches course_web `lib/branding.ts`.
class AppBranding {
  AppBranding._();

  static const String appName = 'Pouyan Education';
  static const String shortName = 'Pouyan';
  static const String tagline =
      'Education Management Information System';

  static const String logoLight = 'assets/logo/pouyan-logo.png';
  static const String logoDark = 'assets/logo/pouyan-logo-dark.png';
  static const String icon = 'assets/logo/pouyan-icon.png';
  static const String iconSmall = 'assets/logo/pouyan-icon-32.png';

  static String logoForBrightness(bool isDark) =>
      isDark ? logoDark : logoLight;
}
