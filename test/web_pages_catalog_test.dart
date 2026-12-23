import 'package:flutter_test/flutter_test.dart';
import 'package:course_emis/config/web_pages_catalog.dart';
import 'package:course_emis/config/web_app_routes.dart';
import 'package:course_emis/config/users_portal_routes.dart';

void main() {
  test('catalog contains every course_web page', () {
    expect(WebPagesCatalog.count, 267);
    expect(WebPagesCatalog.pages.length, 267);
    expect(WebPagesCatalog.pages.map((p) => p.path).toSet().length, 267);
  });

  test('web routes cover catalog pages that need new Flutter routes', () {
    final routePaths = buildWebAppRoutes().map((r) => r.path).toSet();
    expect(routePaths.contains('/screen-sizes'), isTrue);
    expect(routePaths.contains('/about'), isTrue);
    expect(routePaths.contains('/student'), isTrue);
    expect(routePaths.contains('/guardian'), isTrue);
    expect(routePaths.contains('/inventory'), isTrue);
    expect(routePaths.contains('/users'), isTrue);
  });

  test('student and guardian portal routes from course_users are registered', () {
    final paths = buildUsersPortalRoutes().map((r) => r.path).toSet();
    expect(paths.contains('/users-app/student-panel'), isTrue);
    expect(paths.contains('/users-app/parent-panel'), isTrue);
    expect(paths.contains('/users-app/call'), isTrue);
    expect(paths.contains('/users-app/feature-hub'), isTrue);
  });
}
