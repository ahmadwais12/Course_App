import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:course_emis/config/branding.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 24),
                Image.asset(
                  AppBranding.logoForBrightness(isDark),
                  height: 72,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 24),
                Text(
                  AppBranding.appName,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppBranding.tagline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Sign in'),
                    ),
                    OutlinedButton(
                      onPressed: () => context.go('/about'),
                      child: const Text('About'),
                    ),
                    OutlinedButton(
                      onPressed: () => context.go('/features'),
                      child: const Text('Features'),
                    ),
                    OutlinedButton(
                      onPressed: () => context.go('/download'),
                      child: const Text('Download apps'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
