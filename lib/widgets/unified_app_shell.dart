import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:course_emis/config/branding.dart';
import 'package:course_emis/config/web_pages_catalog.dart';
import 'package:course_emis/nav.dart';
import 'package:course_emis/theme.dart';
import 'package:course_emis/widgets/app_shell_scope.dart';
import 'package:course_emis/config/public_paths.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class UnifiedAppShell extends ConsumerStatefulWidget {
  final Widget child;
  const UnifiedAppShell({super.key, required this.child});

  @override
  ConsumerState<UnifiedAppShell> createState() => _UnifiedAppShellState();
}

class _UnifiedAppShellState extends ConsumerState<UnifiedAppShell> {
  bool _collapsed = false;

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    return ListenableBuilder(
      listenable: router.routerDelegate,
      builder: (context, _) {
        final location = router.routeInformationProvider.value.uri.path;
        if (isPublicAppPath(location)) {
          return widget.child;
        }

        final width = MediaQuery.sizeOf(context).width;
        // Desktop / large tablet landscape: Pouyan web chrome.
        if (width >= 1024) {
          return AppShellScope(
            child: _DesktopShell(
              collapsed: _collapsed,
              onToggle: () => setState(() => _collapsed = !_collapsed),
              location: location,
              child: widget.child,
            ),
          );
        }

        // Mobile, iPod, and tablet keep the original touch layouts, which already
        // adapt at 600px. The screen-sizes page documents every breakpoint.
        return widget.child;
      },
    );
  }
}

class _DesktopShell extends ConsumerWidget {
  final bool collapsed;
  final VoidCallback onToggle;
  final String location;
  final Widget child;
  const _DesktopShell({
    required this.collapsed,
    required this.onToggle,
    required this.location,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sidebarWidth = collapsed ? 76.0 : 272.0;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: sidebarWidth,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0C1220) : const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color:
                      isDark ? const Color(0xFF1E293B) : const Color(0xFFE4E4E7),
                ),
              ),
              child: _SidebarNav(collapsed: collapsed, location: location),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
              child: Column(
                children: [
                  _HeaderBar(
                    location: location,
                    collapsed: collapsed,
                    onToggle: onToggle,
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: child,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBar extends ConsumerWidget {
  final String location;
  final bool collapsed;
  final VoidCallback onToggle;
  const _HeaderBar({
    required this.location,
    required this.collapsed,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = WebPagesCatalog.byPath(location);
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: collapsed ? 'Expand sidebar' : 'Collapse sidebar',
            onPressed: onToggle,
            icon: Icon(collapsed ? Icons.menu_open : Icons.menu),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              page?.title ?? location,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            tooltip: 'Screen sizes',
            onPressed: () => context.go('/screen-sizes'),
            icon: const Icon(Icons.aspect_ratio),
          ),
          IconButton(
            tooltip: 'Theme',
            onPressed: () => ref.read(themeModeProvider.notifier).toggleTheme(),
            icon: Icon(Theme.of(context).brightness == Brightness.dark
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.go('/notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
    );
  }
}

class _SidebarNav extends StatelessWidget {
  final bool collapsed;
  final String location;
  const _SidebarNav({required this.collapsed, required this.location});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final items = WebPagesCatalog.pages.where((p) => !p.isPublic).toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: collapsed
              ? Image.asset(AppBranding.icon, height: 36)
              : Image.asset(AppBranding.logoForBrightness(isDark), height: 36),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.builder(
            itemCount: items.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _NavTile(
                  collapsed: collapsed,
                  selected: location == '/screen-sizes',
                  icon: Icons.aspect_ratio,
                  label: 'Screen sizes',
                  onTap: () => context.go('/screen-sizes'),
                );
              }
              final page = items[index - 1];
              if (page.path.contains('[')) {
                return const SizedBox.shrink();
              }
              return _NavTile(
                collapsed: collapsed,
                selected: location == page.path,
                icon: Icons.chevron_right,
                label: page.title,
                onTap: () => context.go(page.path),
              );
            },
          ),
        ),
        _NavTile(
          collapsed: collapsed,
          selected: false,
          icon: Icons.logout,
          label: 'Sign out',
          onTap: () async {
            await Supabase.instance.client.auth.signOut();
            if (context.mounted) context.go('/login');
          },
        ),
      ],
    );
  }
}

class _NavTile extends StatelessWidget {
  final bool collapsed;
  final bool selected;
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _NavTile({
    required this.collapsed,
    required this.selected,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      selected: selected,
      selectedTileColor: const Color(0x3388B6FF),
      leading: Icon(icon, size: 20),
      title: collapsed ? null : Text(label, overflow: TextOverflow.ellipsis),
      onTap: onTap,
    );
  }
}
