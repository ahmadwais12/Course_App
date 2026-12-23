bool isPublicAppPath(String location) {
  const prefixes = <String>[
    '/about',
    '/features',
    '/pricing',
    '/docs',
    '/modules',
    '/businesses',
    '/download',
    '/assistant',
    '/portal',
    '/account-deletion',
    '/login',
    '/signup',
    '/registration',
    '/forgot-password',
    '/onboarding',
    '/splash',
    '/otp',
    '/change-password',
    '/verify',
    '/institute',
  ];
  if (location == '/' || location.isEmpty) return true;
  for (final prefix in prefixes) {
    if (location == prefix || location.startsWith('$prefix/')) {
      return true;
    }
  }
  return false;
}
