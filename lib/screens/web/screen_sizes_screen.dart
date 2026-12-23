import 'package:flutter/material.dart';
import 'package:course_emis/config/branding.dart';

/// Reference page for every supported viewport. Use this to check layout
/// behaviour on phones, iPods, tablets, iPads, and desktop windows.
class ScreenSizesScreen extends StatelessWidget {
  const ScreenSizesScreen({super.key});

  static const breakpoints = <_Breakpoint>[
    _Breakpoint('Phone / iPod', 375, 812, 'Bottom navigation, single column'),
    _Breakpoint('Large phone', 430, 932, 'Bottom navigation, roomy cards'),
    _Breakpoint('Tablet portrait', 768, 1024, 'Navigation rail + two columns'),
    _Breakpoint('iPad / tablet landscape', 1024, 768, 'Web sidebar starts here'),
    _Breakpoint('Laptop', 1280, 800, 'Pouyan web desktop shell'),
    _Breakpoint('Desktop', 1440, 900, 'Expanded sidebar + header chrome'),
    _Breakpoint('Wide desktop', 1920, 1080, 'Same shell, wider content'),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final layout = width >= 1024
        ? 'Desktop / web layout'
        : width >= 600
            ? 'Tablet layout'
            : 'Mobile layout';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          '${AppBranding.appName} screen sizes',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Current viewport: ${width.toStringAsFixed(0)} × ${size.height.toStringAsFixed(0)}  ·  $layout',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final bp in breakpoints)
              _SizeCard(breakpoint: bp, active: _isActive(width, bp.width)),
          ],
        ),
        const SizedBox(height: 24),
        const _RuleCard(
          title: 'Mobile  ·  < 600px',
          body:
              'Phones and iPods use a compact header, stacked content, and the curved bottom navigation from the original apps.',
        ),
        const _RuleCard(
          title: 'Tablet / iPad  ·  600–1023px',
          body:
              'Tablets keep touch-first navigation with a wider content column and two-up cards. Landscape iPads at 1024px switch to the desktop shell.',
        ),
        const _RuleCard(
          title: 'Desktop  ·  ≥ 1024px',
          body:
              'Windows, Linux, macOS, and large tablets use the Pouyan web layout: floating sidebar, rounded header, theme toggle, language, notifications, and profile.',
        ),
      ],
    );
  }

  bool _isActive(double width, double target) {
    if (target < 600) return width < 600;
    if (target < 1024) return width >= 600 && width < 1024;
    return width >= 1024;
  }
}

class _Breakpoint {
  final String name;
  final double width;
  final double height;
  final String note;
  const _Breakpoint(this.name, this.width, this.height, this.note);
}

class _SizeCard extends StatelessWidget {
  final _Breakpoint breakpoint;
  final bool active;
  const _SizeCard({required this.breakpoint, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: active ? const Color(0xFF88B6FF) : Theme.of(context).dividerColor,
          width: active ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(breakpoint.name,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('${breakpoint.width.toInt()} × ${breakpoint.height.toInt()}'),
          const SizedBox(height: 8),
          Text(breakpoint.note, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _RuleCard extends StatelessWidget {
  final String title;
  final String body;
  const _RuleCard({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(body),
      ),
    );
  }
}
