import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:course_emis/config/branding.dart';

class PublicInfoScreen extends StatelessWidget {
  final String kind;
  final String? slug;
  const PublicInfoScreen({super.key, required this.kind, this.slug});

  @override
  Widget build(BuildContext context) {
    final title = _titleFor(kind, slug);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Image.asset(AppBranding.logoLight, height: 48, fit: BoxFit.contain),
          const SizedBox(height: 16),
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Text(_bodyFor(kind, slug)),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/login'),
            child: const Text('Open workspace'),
          ),
        ],
      ),
    );
  }

  String _titleFor(String kind, String? slug) {
    if (kind == 'institute' && slug != null) return slug;
    return kind
        .split(RegExp(r'[-/]'))
        .where((p) => p.isNotEmpty)
        .map((p) => p[0].toUpperCase() + p.substring(1))
        .join(' ');
  }

  String _bodyFor(String kind, String? slug) {
    switch (kind) {
      case 'about':
        return 'Pouyan Education helps schools, academies, and training centers manage students, courses, attendance, payments, staff, and reports in one secure platform.';
      case 'features':
        return 'Admissions, academics, finance, HR, inventory, messaging, portals, and reporting — the same modules as the Pouyan web workspace, now on mobile and desktop.';
      case 'pricing':
        return 'Plans are managed in the Pouyan workspace. Sign in to review the plan assigned to your institute.';
      case 'docs':
        return 'Use the in-app pages to run daily work. Desktop uses the same layout as the Pouyan web app.';
      case 'modules':
        return 'Every Pouyan web module is available in this app, including student, teacher, guardian, employee, and leave portals.';
      case 'businesses':
        return 'Browse institutes that use Pouyan, then sign in to the workspace for that organization.';
      case 'download':
        return 'This Flutter app runs on Android, iOS, iPadOS, Windows, Linux, and macOS.';
      case 'assistant':
        return 'Ask the Pouyan assistant from the workspace after you sign in.';
      case 'portal':
        return 'Students, guardians, teachers, employees, and leave approvers each have a dedicated portal.';
      case 'account-deletion':
        return 'Request account deletion from your profile after signing in, or contact your institute administrator.';
      case 'institute':
        return 'Public institute page for ${slug ?? 'this organization'}.';
      default:
        return 'Pouyan Education public page.';
    }
  }
}
