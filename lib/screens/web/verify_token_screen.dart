import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:course_emis/config/branding.dart';

class VerifyTokenScreen extends StatelessWidget {
  final String token;
  const VerifyTokenScreen({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify ID card')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AppBranding.icon, height: 64),
                  const SizedBox(height: 16),
                  Text(AppBranding.appName,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text('Verification token'),
                  const SizedBox(height: 8),
                  SelectableText(token, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Sign in'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
